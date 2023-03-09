From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.04 -> 17.05
Date: Thu, 09 Mar 2023 22:06:58 +0000
Message-ID: <217846.rc1131667455@nixpkgs.nixlore.dev>
In-Reply-To: <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
References: <217846@nixpkgs.nixlore.dev> <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217846#discussion_r1131667455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -22,40 +22,33 @@ stdenv.mkDerivation rec {
> [...]
> +    "DEST_BIN=${placeholder "out"}/bin"
> +    "DEST_SHARE=${placeholder "lib"}/lib/p7zip"
> +    "DEST_MAN=${placeholder "man"}/share/man"
> +    "DEST_SHARE_DOC=${placeholder "doc"}/share/doc/p7zip"
> +  ];
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
> +  outputs = [ "out" "lib" "doc" "man" ];

Outputs typically go between `version` and `src` https://github.com/jtojnar/nixpkgs-hammering/blob/243b81c687aac33d6716957c0cd2235c81631044/explanations/attribute-ordering.md
