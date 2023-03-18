From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sat, 18 Mar 2023 20:27:54 +0000
Message-ID: <221321.rc1141150237@nixpkgs.nixlore.dev>
In-Reply-To: <221321.patch.a2e6f1335bdd@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev> <221321.patch.a2e6f1335bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#discussion_r1141150237
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,75 @@
> [...]
> +let
> +  cfg = config.services.keyd;
> +in
> +{
> +  options = {
> +    services.keyd = {
> +      enable = mkEnableOption (lib.mdDoc "keyd, a key remapping daemon");
> +      extraConfig = mkOption {

`extraConfig` options are in general not that great because they are very, very hard to compose. this looks like it could use `pkgs.formats.ini` for everything except the `ids` section, but that could be added with `runCommand` (and exposed as its own option).
