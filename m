From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 22 Jun 2023 07:58:39 +0000
Message-ID: <238777.rc1238151273@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237004431@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237004431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1238151273
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,137 @@
> [...]
> +  kernelVersion = config.boot.kernelPackages.kernel.version;
> +  linux_6_3 = (lib.versionAtLeast kernelVersion "6.3");
> +in
> +{
> +  options.services.esdm = {
> +    enable = lib.mkEnableOption (lib.mdDoc "ESDM service configuration");
> +    package = lib.mkPackageOptionMD pkgs "esdm" { };
> +    kernelEnable = lib.mkOption {

`kernelEnable` is now changed from mkOption to mkEnableOption. It is also renamed now to give more information on what it does. And the description should now be more informative.
(See commit: https://github.com/NixOS/nixpkgs/pull/238777/commits/7dab9541778a79c20bc135cfc2a8fcafa2adcaf5)
