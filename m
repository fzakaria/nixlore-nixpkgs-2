From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] rhash: fix static build
Date: Sun, 02 May 2021 16:55:18 +0000
Message-ID: <121483.rc624723946@nixpkgs.nixlore.dev>
In-Reply-To: <121483.patch.73447fb43f64@nixpkgs.nixlore.dev>
References: <121483@nixpkgs.nixlore.dev> <121483.patch.73447fb43f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121483#discussion_r624723946
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
> @@ -11,16 +14,49 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ which ];
> +  patches = [
> +    ( fetchpatch {
> +      url = "https://github.com/rhash/RHash/pull/160/commits/ff3cfb65e4d8ed64a40d61213c36f328c1e44aef.patch";
> +      sha256 = "1ppir5is2nr4bvsx7d19qcd15qdscg43fr3chqzbv19z85n2yzh8";
> +    })
> +  ];

oh right, this would cause a mass rebuild :(
