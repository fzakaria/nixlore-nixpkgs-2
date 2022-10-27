From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add darwin support
Date: Thu, 27 Oct 2022 16:51:01 +0000
Message-ID: <197959.rc1007140012@nixpkgs.nixlore.dev>
In-Reply-To: <197959.rc1006864245@nixpkgs.nixlore.dev>
References: <197959@nixpkgs.nixlore.dev> <197959.rc1006864245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197959#discussion_r1007140012
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -28,13 +28,30 @@ stdenv.mkDerivation rec {
> [...]
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
> +    "-D_DARWIN_C_SOURCE"
> +  ];
> +
> +  NIX_LDFLAGS = lib.optionals stdenv.isDarwin [
> +    "-framework CoreFoundation"
> +    "-framework IOKit"
> +  ];

So upstream wasn't adding the frameworks to the compiler arguments, and thus it's required, right?

I ask since you usually have to add these frameworks as inputs, but it seems that they're being propagated from some other dependency.
