From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Wed, 27 Sep 2023 22:04:55 +0000
Message-ID: <254813.rc1339272920@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1337547010@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1337547010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1339272920
X-GitHub-Login: lorenzleutgeb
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

@fricklerhandwerk, @mightyiam could you please tell me what the current policy on `lib.mdDoc` is? If it should still be used to make backporting easier, then the comment above its definition is very misleading:
https://github.com/NixOS/nixpkgs/blob/8ab2b1221df4ffaafe779f7c2e4880977695d8d5/lib/options.nix#L346-L349
