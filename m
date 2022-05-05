From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Thu, 05 May 2022 06:41:51 +0000
Message-ID: <169296.rc865594221@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc865345686@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc865345686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865594221
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +, developerBuild ? false
> +, decryptSslTraffic ? false
> +, debug ? false
> +}:
> +
> +let
> +
> +  stdenvActual = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;

A dependency `pkgsLLVM.kexec-tools` is failing now, I cannot test this, but I assume this has to be a leftover from qt5.
