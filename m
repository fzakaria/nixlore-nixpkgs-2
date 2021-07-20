From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 20 Jul 2021 12:25:32 +0000
Message-ID: <126411.rc673073935@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.4cabdf3bb8d4@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.4cabdf3bb8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r673073935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
> @@ -2,20 +2,26 @@
> [...]
> +  preConfigure = ''
> +    rm version
> +    aclocal
> +  '';
> +
>    buildInputs = with lib;
> -     [ pkg-config mecab kytea libedit ]
> +     [ autoconf automake pkg-config mecab kytea libedit ]

``autoconf automake pkg-config`` go into nativeBuildInput.
