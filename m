From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: support cross compile
Date: Sun, 03 Apr 2022 19:34:48 +0000
Message-ID: <167062.rc841267468@nixpkgs.nixlore.dev>
In-Reply-To: <167062.patch.93dd7a21ae17@nixpkgs.nixlore.dev>
References: <167062@nixpkgs.nixlore.dev> <167062.patch.93dd7a21ae17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167062#discussion_r841267468
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -11,11 +11,13 @@ stdenv.mkDerivation rec {
>      sha256 = "05hjhlp6lk8yjcy59zywpf0r6s0h0b9zxq0lw66dh9x8vxrhaq6s";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper ];
> +  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper protobuf ]
> +    ++ (with perlPackages; [ perl IOTty ]);
>    buildInputs = [ protobuf ncurses zlib openssl bash-completion ]

I guess protobuf is still needed in buildInput, but did you check by chance?
