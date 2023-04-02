From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Sun, 02 Apr 2023 16:46:39 +0000
Message-ID: <217249.rc1155342649@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112701246@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112701246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1155342649
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26702,14 +26704,17 @@ with pkgs;
>      withHomed = false;
>      withHwdb = false;
>      withImportd = false;
> +    withKmod = false;

mobile-nixos at least uses the udevd from systemdMinimal, so this change breaks mobile-nixos.

I think it's fair enough to say that systemdStage1 or a full systemd should be used instead, but in that case we should probably also prevent udevd and rules from being installed at all in the minimal (libudev-only) variant of the package -- because I imagine cases where a kmod-free `udevd` is indeed desired should be extremely rare and if someone needs that they'll probably know it.
