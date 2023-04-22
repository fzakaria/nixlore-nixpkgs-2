From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: change `acmeCA` default to `null`, omit empty `bind` directive
Date: Sat, 22 Apr 2023 20:06:00 +0000
Message-ID: <219791.c1518753760@nixpkgs.nixlore.dev>
In-Reply-To: <219791@nixpkgs.nixlore.dev>
References: <219791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219791#issuecomment-1518753760
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac
> I'm thinking there could be consequences for people already using caddy via the module changing their CA
> Is it worth having a nixos state check and existing deployments use the old value?

Sorry for responding that late.
I would argue this isn't really a breaking change.

Caddy has two CAs enabled by default right now. Let's Encrypt (LE) and ZeroSSL.
LE will be tried first (unless Caddy already knows that rate-limits have been reached) and only then fall back to ZeroSSL.

Sure, both CAs have different trust-chains.
But this doesn't really matter these days.

Except with WebRTC/TURN on Android and iOS (e.g. matrix.org/element.io), where LE isn't trusted, but ZeroSSL is lol

I wrote about that briefly a few months back in https://caddy.community/t/need-help-modifying-yaml-config-to-use-preferred-chains-with-isrg-root-x1/18634/5)

Also, domains/vhosts that leverage [`CAA` dns records](https://en.wikipedia.org/wiki/DNS_Certification_Authority_Authorization) aren't negatively affected by this change either.
E.g. a domain that has `CAA` set up to only allow LE, won't be able to issue a certificate from ZeroSSL.

In such case, Caddy will try LE first, which could fail _temporarily_ if LE is down or having issues or whatever, then fall back to ZeroSSL, which fails as well due `CAA` and then just loop around to retry LE.

---

So no, I don't think a `system.stateVersion` check is needed here :)
