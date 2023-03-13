From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 23:24:07 +0000
Message-ID: <221075.rc1134715086@nixpkgs.nixlore.dev>
In-Reply-To: <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1134715086
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +let
> +  cfg = config.programs.regreet;
> +  settingsFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.programs.regreet = {
> +    enable = lib.mkEnableOption (lib.mdDoc "") // {

What is the `//` for? If this is a mistake: value of `description` is just a string, not a markdown doc-string. The first parameter of `lib.mkEnableOption` is `lib.mdDoc ""` which is overwritten by `description`'s regular string.

If you wanted to `//` with an attrset so that `description` would be there for symmetry sake, `description = lib.mdDoc ''...` and `lib.mkEnableOption null // {...` would work.

But, I think this is a mistake because `package = lib.mkPackageOptionMD` is also asymmetrical with the rest of the `lib.mkOption`s.
