From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Wed, 09 Mar 2022 11:38:32 +0000
Message-ID: <163009.rc822559253@nixpkgs.nixlore.dev>
In-Reply-To: <163009.rc822037718@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.rc822037718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822559253
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,152 @@
> [...]
> +      (mapAttrsToList
> +        (_: { path, ... }: if hasPrefix "/dev/" path then [ "${path} rw" ] else [ ])
> +        cfg.server.exports);
> +in
> +{
> +  options = {
> +    services.nbd = {
> +      server = {

I was thinking we'll probably also want `services.nbd.client`, but that would be a separate PR.  I think it would look cleaner with `services.nbd.*` instead of `services.nbd-server` and `server.nbd-client`.
