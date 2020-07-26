From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Sun, 26 Jul 2020 21:00:58 +0000
Message-ID: <93777.rc460572980@nixpkgs.nixlore.dev>
In-Reply-To: <93777.patch.e1973fff10e5@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.patch.e1973fff10e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460572980
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
> @@ -0,0 +1,33 @@
> +{ lib, pkgs, config, ... }:
> +let
> +  cfg = config.services.matrix-corporal;
> +in
> +{
> +  options.services.matrix-corporal = {

You should add some options (like `authSharedSecretFile`) for secrets so they aren't placed in `settings` and end up in the nix store.
If you do this you can have a `preStart` script to replace the secrets with `jq` at runtime and keep your secrets safe.

Let me know if you need any details on this.
