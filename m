From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs-tools-ng: unbreak on x86_64-darwin
Date: Sat, 24 Dec 2022 23:28:51 +0000
Message-ID: <207433.rc1056881977@nixpkgs.nixlore.dev>
In-Reply-To: <207433.rc1056858095@nixpkgs.nixlore.dev>
References: <207433@nixpkgs.nixlore.dev> <207433.rc1056858095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207433#discussion_r1056881977
X-GitHub-Login: Mindavi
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

Thanks for referencing that! It seems like a strange design choice, but I guess you were not involves in that.
