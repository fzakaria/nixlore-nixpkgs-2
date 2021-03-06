From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/droidcam: init
Date: Sat, 06 Mar 2021 13:17:17 +0000
Message-ID: <109267.rc588881360@nixpkgs.nixlore.dev>
In-Reply-To: <109267.patch.a367ebf4e7a5@nixpkgs.nixlore.dev>
References: <109267@nixpkgs.nixlore.dev> <109267.patch.a367ebf4e7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109267#discussion_r588881360
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/droidcam.nix b/nixos/modules/programs/droidcam.nix
> @@ -0,0 +1,16 @@
> [...]
> +with lib;
> +
> +{
> +  options.services.droidcam = {
> +    enable = mkEnableOption "DroidCam client";
> +  };
> +
> +  config = lib.mkIf cfg.enable {

```suggestion
  config = lib.mkIf config.programs.droidcam.enable {
```
`cfg` is not defined.
