From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 07 Jun 2020 22:41:17 +0000
Message-ID: <89775.rc436408779@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r436408779
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -11,7 +11,7 @@ deployAndroidPackage {
>      patchShebangs .
> 
>      patch -p1 \
> -      --no-backup-if-mismatch < ${./make_standalone_toolchain.py_18.patch}
> +      --no-backup-if-mismatch < ${./make_standalone_toolchain.py_18.patch} || true

Apparently this isn't needed on newer NDKs and actually fails.
