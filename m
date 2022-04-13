From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-libtorrent: patch test to pass with glibc 2.34
Date: Wed, 13 Apr 2022 10:54:56 +0000
Message-ID: <168441.rc849349292@nixpkgs.nixlore.dev>
In-Reply-To: <168441.patch.3f0ba39c1d8c@nixpkgs.nixlore.dev>
References: <168441@nixpkgs.nixlore.dev> <168441.patch.3f0ba39c1d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168441#discussion_r849349292
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent.nix b/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent.nix
> @@ -18,9 +18,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-S3DOKzXkvU+ZJxfrxwLXCVBnepzmiZ+3iiQqz084BEk=";
>    };
>  
> +  patches = [ ./libtorrent-glibc-2.34.patch ];

```suggestion
  patches = [ 
    # Compile with new glibc
    ./libtorrent-glibc-2.34.patch 
  ];
```
