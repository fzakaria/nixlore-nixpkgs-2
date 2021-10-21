From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rtorrent update to master
Date: Thu, 21 Oct 2021 22:50:34 +0000
Message-ID: <142518.rc734096489@nixpkgs.nixlore.dev>
In-Reply-To: <142518.patch.3199dc10b71f@nixpkgs.nixlore.dev>
References: <142518@nixpkgs.nixlore.dev> <142518.patch.3199dc10b71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142518#discussion_r734096489
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7164,9 +7164,21 @@ with pkgs;
> [...]
> +  jesec-rtorrent = recurseIntoAttrs
> +    (callPackage ../tools/networking/p2p/jesec-rtorrent {
> +      callPackage = newScope pkgs.jesec-rtorrent;
> +    });
>  
> -  libtorrent-jesec = callPackage ../tools/networking/p2p/libtorrent-jesec { };
> +  rtorrent-jesec = jesec-rtorrent.rtorrent;
> +  libtorrent-jesec = jesec-rtorrent.libtorrent;

@winterqt it looks fine to me. It will not hurt anyone to maintain backwards compatibility here.
