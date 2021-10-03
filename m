From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: fix build
Date: Sun, 03 Oct 2021 12:53:14 +0000
Message-ID: <140331.rc720824776@nixpkgs.nixlore.dev>
In-Reply-To: <140331.rc720741976@nixpkgs.nixlore.dev>
References: <140331@nixpkgs.nixlore.dev> <140331.rc720741976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140331#discussion_r720824776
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

I realize this has now been merged, but I looked into it and it seems `placeholder` is only meant to be used in places where output paths are unavailable via environment variables (i.e. anywhere besides phase and pre-/post-phase scripts). Related forum post: https://discourse.nixos.org/t/what-is-the-difference-between-placeholder-out-and-out/4862/2
