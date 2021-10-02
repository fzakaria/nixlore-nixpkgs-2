From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: fix build
Date: Sat, 02 Oct 2021 23:38:28 +0000
Message-ID: <140331.rc720742586@nixpkgs.nixlore.dev>
In-Reply-To: <140331.rc720741976@nixpkgs.nixlore.dev>
References: <140331@nixpkgs.nixlore.dev> <140331.rc720741976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140331#discussion_r720742586
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/direwolf/default.nix b/pkgs/applications/radio/direwolf/default.nix
> @@ -22,22 +22,23 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [
> -    ./udev-fix.patch
> -  ];
> -
>    postPatch = ''
> +    substituteInPlace conf/CMakeLists.txt \
> +      --replace /etc/udev/rules.d/ $out/lib/udev/rules.d/

What do you mean by placeholder?
