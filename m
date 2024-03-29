From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 12:17:52 +0000
Message-ID: <247118.c2027171896@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#issuecomment-2027171896
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I rewrote the whole thing, thanks a lot for your work @PatrickDaG 

## Split modules

Each part is now activable independently : 
- signal service
- management service
- static dashboard
- coturn server

This split configuration also allows to setup nginx only for the parts that we want @jvanbruegge, the use of certificates for the coturn server is also independent now.

There is also the option to enable everything at once with `services.netbird.server.enable`

## Secrets

To use secrets in the management config, there is nifty function https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L174 so we can either pass a value directly as a string that will end up in the store, or we can instead pass `{ _secret = "/path/to/secret"; }` and the secret will be subtituted in the config at runtime.

I added the option to pass the turn user password as a secret as well, using the same mechanism that the coturn module uses for the auth-secret
