From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 28 Sep 2023 15:08:30 +0000
Message-ID: <254813.rc1340305683@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1337547010@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1337547010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1340305683
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,220 @@
> [...]
> +with lib; let
> +  cfg = config.services.rosenpass;
> +  opt = options.services.rosenpass;
> +  settingsFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.rosenpass = with types; {
> +    enable = mkEnableOption "Rosenpass";

`mdDoc` is no longer *needed*, but for the current release cycle we *should* still use it for compatibility (like sandro already mentioned). not using it is permissible, but discouraged until 23.11 is out.
