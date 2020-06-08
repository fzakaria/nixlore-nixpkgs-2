From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Mon, 08 Jun 2020 08:37:34 +0000
Message-ID: <89775.rc436538151@nixpkgs.nixlore.dev>
In-Reply-To: <89775.rc436408779@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.rc436408779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r436538151
X-GitHub-Login: jakubgs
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

I'm glad you are fixing this, I had to fix this one in my fork too: https://github.com/status-im/nixpkgs/commit/6dacca5e
