From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: explicityly use native versions of packages run during build
Date: Wed, 16 Dec 2020 10:27:03 +0000
Message-ID: <107000.rc544183414@nixpkgs.nixlore.dev>
In-Reply-To: <107000.patch.c8ec87ce9a31@nixpkgs.nixlore.dev>
References: <107000@nixpkgs.nixlore.dev> <107000.patch.c8ec87ce9a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107000#discussion_r544183414
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1xbd1lmchq9pdrplkr2db28xqafyw753qbhnrfn8pxdg3inxxqvq";
>    };
>  
> -  buildInputs = [ python ensureNewerSourcesForZipFilesHook ];
> +  nativeBuildInputs = [ buildPackages.python ensureNewerSourcesForZipFilesHook ];

Wouldn't this re-introduce a python 2 reference to the closure?
