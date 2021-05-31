From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: 0.9.8-r13 -> 0.9.8-r14
Date: Mon, 31 May 2021 01:03:16 +0000
Message-ID: <125014.rc642156410@nixpkgs.nixlore.dev>
In-Reply-To: <125014.patch.9e95d55c5b46@nixpkgs.nixlore.dev>
References: <125014@nixpkgs.nixlore.dev> <125014.patch.9e95d55c5b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125014#discussion_r642156410
X-GitHub-Login: winterqt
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

As of this release, tests can now be re-enabled. However, there may be an issue with them not being picked up at all (see https://github.com/jesec/libtorrent/issues/1#issuecomment-851100316)

No matter if this behavior is intended or not, should tests be disabled until running the tests isn't a no-op, even if it doesn't error?
