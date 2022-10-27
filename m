From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add darwin support
Date: Thu, 27 Oct 2022 13:48:50 +0000
Message-ID: <197959.rc1006899389@nixpkgs.nixlore.dev>
In-Reply-To: <197959.rc1006863236@nixpkgs.nixlore.dev>
References: <197959@nixpkgs.nixlore.dev> <197959.rc1006863236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197959#discussion_r1006899389
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2032,7 +2032,7 @@ with pkgs;
>    android-backup-extractor = callPackage ../tools/backup/android-backup-extractor {};
>  
>    android-tools = lowPrio (callPackage ../tools/misc/android-tools {
> -    stdenv = if stdenv.targetPlatform.isAarch64 then gcc10Stdenv else stdenv;
> +    stdenv = if (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isLinux) then gcc10Stdenv else stdenv;
>    });

Done. Thanks!
