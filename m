From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Tue, 23 Nov 2021 13:09:30 +0000
Message-ID: <146751.rc755106700@nixpkgs.nixlore.dev>
In-Reply-To: <146751.rc754724092@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev> <146751.rc754724092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#discussion_r755106700
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/asusd.nix b/nixos/modules/services/misc/asusd.nix
> @@ -0,0 +1,77 @@
> [...]
> +  cfg = config.services.asusd;
> +  tomlFormat = pkgs.formats.toml {};
> +in
> +{
> +  options = {
> +    services.asusd = {
> +      enable = mkEnableOption ''
> +        Provides an interface for rootless control of some system functions most users wish to control such as fan speeds, keyboard LEDs, graphics modes.

Oh oof, keen eye. That is indeed confusing. I've removed the period at the end of the string, kept the one at the end of the first line.

> Sometimes mkEnableOption is more confusing than the value it provides...

Indeed :sweat_smile:
