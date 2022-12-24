From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs-tools-ng: unbreak on x86_64-darwin
Date: Sat, 24 Dec 2022 19:31:24 +0000
Message-ID: <207433.rc1056866448@nixpkgs.nixlore.dev>
In-Reply-To: <207433.rc1056858095@nixpkgs.nixlore.dev>
References: <207433@nixpkgs.nixlore.dev> <207433.rc1056858095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207433#discussion_r1056866448
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11886,7 +11886,7 @@ with pkgs;
>  
>    squashfsTools = callPackage ../tools/filesystems/squashfs { };
>  
> -  squashfs-tools-ng = callPackage ../tools/filesystems/squashfs-tools-ng { };
> +  squashfs-tools-ng = darwin.apple_sdk_11_0.callPackage ../tools/filesystems/squashfs-tools-ng { };

This is actually documented [here](https://github.com/NixOS/nixpkgs/blob/25ccd71ff83a1b6e961588ee65c9f18a7c8f0a92/doc/stdenv/platform-notes.chapter.md), in the last few lines.
