From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-matrix: set c compiler to cc, fixes build on osx
Date: Mon, 13 Jul 2020 09:40:28 +0000
Message-ID: <91978.rc453524790@nixpkgs.nixlore.dev>
In-Reply-To: <91978.patch.083772d7eeb0@nixpkgs.nixlore.dev>
References: <91978@nixpkgs.nixlore.dev> <91978.patch.083772d7eeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91978#discussion_r453524790
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
> @@ -4,6 +4,8 @@ stdenv.mkDerivation rec {
>    pname = "purple-matrix-unstable";
>    version = "2019-06-06";
>  
> +  buildFlags = [ "CC=cc" ];

Please add a comment explaining why this is necessary. People looking at this in the future may not know that this fixes the darwin build, and therefore just remove it (since the linux build works without that line). Or worse, they may never remove it even when it is not necessary anymore because they do not know what it does.

Also it looks like this is something that should get fixed upstream. It would be nice to create an upstream issue/PR and link that in the comment.
