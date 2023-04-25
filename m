From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsMusl.firefox: fix build
Date: Tue, 25 Apr 2023 20:17:29 +0000
Message-ID: <198773.rc1176996987@nixpkgs.nixlore.dev>
In-Reply-To: <198773.rc1161759910@nixpkgs.nixlore.dev>
References: <198773@nixpkgs.nixlore.dev> <198773.rc1161759910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198773#discussion_r1176996987
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -317,6 +325,8 @@ buildStdenv.mkDerivation ({
>       configureFlagsArray+=(
>         "--enable-profile-generate=cross"
>       )
> +     OLD_LDFLAGS="$LDFLAGS"
> +     LDFLAGS="-Wl,-rpath,$(pwd)/mozobj/dist/${binaryName}"

I added comments :)
