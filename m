From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Fri, 02 Apr 2021 01:30:28 +0000
Message-ID: <118269.rc606028243@nixpkgs.nixlore.dev>
In-Reply-To: <118269.rc605881067@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.rc605881067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r606028243
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
> @@ -11,14 +21,24 @@ mkDerivation rec {
>      sha256 = "125rq8ji83nw6chfw43i0h9c38hjqh1qjibb0gnf9wrigar9zc8b";
>    };
>  
> -  nativeBuildInputs = [ cmake readline pkg-config ];
> +  patches = lib.optional stdenv.isDarwin ./darwin-dont-vendor-dependencies.patch;

I haven't created an upstream PR for this because it only solves a Nixpkgs packaging issue and won't benefit upstream.
