From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Tue, 23 Nov 2021 12:56:33 +0000
Message-ID: <146751.rc755096948@nixpkgs.nixlore.dev>
In-Reply-To: <146751.rc754724092@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev> <146751.rc754724092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#discussion_r755096948
X-GitHub-Login: aanderse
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

Sorry you still need to drop the trailing period! Sometimes `mkEnableOption` is more confusing than the value it provides...
