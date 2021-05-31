From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: 0.9.8-r13 -> 0.9.8-r14
Date: Mon, 31 May 2021 07:17:05 +0000
Message-ID: <125014.rc642265733@nixpkgs.nixlore.dev>
In-Reply-To: <125014.rc642156410@nixpkgs.nixlore.dev>
References: <125014@nixpkgs.nixlore.dev> <125014.rc642156410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125014#discussion_r642265733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/libtorrent-jesec/default.nix b/pkgs/tools/networking/p2p/libtorrent-jesec/default.nix
> @@ -2,20 +2,19 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ openssl zlib ];
>  
> -  # https://github.com/jesec/libtorrent/issues/1
> -  doCheck = false;
> +  doCheck = true;

Can you fetchpatch https://github.com/jesec/libtorrent/commit/a38205ce06aadc9908478ec3a9c8aefd9be06344? Otherwise we think we have test coverage when we really don't have it.
