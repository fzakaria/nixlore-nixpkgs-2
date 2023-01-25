From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 25 Jan 2023 13:48:16 +0000
Message-ID: <192197.rc1086662382@nixpkgs.nixlore.dev>
In-Reply-To: <192197.patch.42815b4a0ca4@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev> <192197.patch.42815b4a0ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#discussion_r1086662382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -1,11 +1,13 @@
> [...]
>  , openssl_1_1
>  , wxGTK32
>  , buildPackages
>  , stdenv
>  , wxSupport ? true
> -, systemdSupport ? stdenv.isLinux
> +, systemd
> +, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd

This must be moved inside the package definition of erlang otherwise there can be strange scenarios with overrides.
