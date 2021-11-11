From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Thu, 11 Nov 2021 21:41:03 +0000
Message-ID: <144452.rc747834627@nixpkgs.nixlore.dev>
In-Reply-To: <144452.rc742104427@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.rc742104427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r747834627
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/xtensa/newlib.nix b/pkgs/development/misc/xtensa/newlib.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  dontDisableStatic = true;
> +
> +  passthru = {
> +    incdir = "/${stdenv.targetPlatform.config}/include";
> +    libdir = "/${stdenv.targetPlatform.config}/lib";
> +  };

All of those need some other refactoring actually, I'd rather submit separately.
