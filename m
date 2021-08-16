From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: update ca option
Date: Mon, 16 Aug 2021 09:16:59 +0000
Message-ID: <133671.c899357365@nixpkgs.nixlore.dev>
In-Reply-To: <133671@nixpkgs.nixlore.dev>
References: <133671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133671#issuecomment-899357365
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @davidak thanks to both of you

just to recap the changes, other than the indentation (because I added an extra if conditions) there are 2 changes:
- The "issuer" field in TLS automation policies was changed to "issuers" (The singular form was deprecated on v2.3.0, see [caddy 2.3.0 release notes](https://github.com/caddyserver/caddy/releases/tag/v2.3.0)
- Related to that change, now it's possible to set the `ca` option to null. That way, nix will not add any issuers automatically, which  makes sense in more complex configurations.
