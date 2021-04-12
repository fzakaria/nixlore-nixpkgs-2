From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Mon, 12 Apr 2021 15:02:44 +0000
Message-ID: <118269.rc611710115@nixpkgs.nixlore.dev>
In-Reply-To: <118269.rc605881067@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.rc605881067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r611710115
X-GitHub-Login: SuperSandro2000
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

Can we apply the patch unconditional?
