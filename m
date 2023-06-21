From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:17:14 +0000
Message-ID: <238777.rc1237266262@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237005973@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237005973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237266262
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [
> +      ({
> +        systemd.packages = [ cfg.package ];
> +
> +        assertions = lib.lists.singleton {
> +          assertion = (linux_6_3 || cfg.kernelEnable) == true;

That is a bit tidier.  See commit: (https://github.com/NixOS/nixpkgs/pull/238777/commits/8be5b2fe775d868b1c853f97d5f2e744cd219380)
