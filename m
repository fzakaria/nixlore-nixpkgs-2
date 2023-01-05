From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 12:18:01 +0000
Message-ID: <209128.rc1062412123@nixpkgs.nixlore.dev>
In-Reply-To: <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1062412123
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -102,6 +99,7 @@ in stdenv.mkDerivation rec {
>      changelog = "https://github.com/libfuse/libfuse/releases/tag/fuse-${version}";
>      platforms = platforms.linux;
>      license = with licenses; [ gpl2Only lgpl21Only ];
> -    maintainers = [ maintainers.primeos ];
> +    maintainers = with maintainers; [ primeos oxalica ];
> +    outputsToInstall = [ "bin" "man" ] ++ lib.optional isFuse3 "common";

"man" installed by default ? many other package don't add it by default.
