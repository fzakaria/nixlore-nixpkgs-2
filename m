From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Mon, 22 May 2023 07:20:02 +0000
Message-ID: <232713.rc1200066999@nixpkgs.nixlore.dev>
In-Reply-To: <232713.patch.b1a49db9145f@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev> <232713.patch.b1a49db9145f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#discussion_r1200066999
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -90,7 +95,6 @@ stdenv.mkDerivation rec {
>      changelog = "https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v${lib.versions.majorMinor version}/v${version}-ReleaseNotes";
>      # https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/tree/README.licensing
>      license = with licenses; [ gpl2Only gpl2Plus gpl3Plus lgpl21Plus bsd3 bsdOriginalUC publicDomain ];
> -    platforms = platforms.linux;
>      priority = 6; # lower priority than coreutils ("kill") and shadow ("login" etc.) packages

Still need to have `platforms` here. Set to `platforms = platforms.unix`.
