From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rtorrent update to master
Date: Thu, 21 Oct 2021 22:21:10 +0000
Message-ID: <142518.rc734084385@nixpkgs.nixlore.dev>
In-Reply-To: <142518.rc734070893@nixpkgs.nixlore.dev>
References: <142518@nixpkgs.nixlore.dev> <142518.rc734070893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142518#discussion_r734084385
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7164,9 +7164,17 @@ with pkgs;
>  
>    libnids = callPackage ../tools/networking/libnids { };
>  
> -  libtorrent = callPackage ../tools/networking/p2p/libtorrent { };

Well...

- Seeking by libtorrent on Google, it does not return this library, but the Rasterbar one. Indeed, libtorrent.org is the Rasterbar libtorrent homepage.
- I grepped for this specific library on nixpkgs, and I did not found any package besides rtorrent that uses it.
- In my humble opinion, they are separated because the developer is a smart guy and prefers to split the backend to a library. It compels to treat libtorrent+rtorrent as a package set.

Anyway, it can be easily solved by "aliasing". I will do that right now.
