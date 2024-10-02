From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Add systemd startup notification
Date: Wed, 02 Oct 2024 14:56:44 +0000
Message-ID: <250638.c2388877973@nixpkgs.nixlore.dev>
In-Reply-To: <250638@nixpkgs.nixlore.dev>
References: <250638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250638#issuecomment-2388877973
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was debugging other things, skimmed over the module code and was surprised :-D

It didn't cause any issues on my side, but it sets a dangerous precedent - If we add additional knobs for every possible combination of other providers that could be running on the same machine, it'll increase complexity a lot.

Following that logic, we should also add logic and dependencies for every thing that can speak generic OIDC too (Nextcloud, Authelia, kanidm, keycloak, dex, …), and I don't think that's desirable.

I'd generally prefer applications themselves to be a bit more tolerant to unreachable remote endpoints, and retrying a few times with backoffs. It removes the need for us adding a dependency (which we cannot do if things run on two machines anyways).

So for this specific case, I'd personally prefer this to live in individual machine config. The amount of people running keycloak and oauth2-proxy, and not getting notifications here is probably very small.
