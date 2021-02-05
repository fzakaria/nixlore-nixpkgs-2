From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: explicityly use native versions of packages run during build
Date: Fri, 05 Feb 2021 07:51:26 +0000
Message-ID: <107000.rc570778513@nixpkgs.nixlore.dev>
In-Reply-To: <107000.rc544183414@nixpkgs.nixlore.dev>
References: <107000@nixpkgs.nixlore.dev> <107000.rc544183414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107000#discussion_r570778513
X-GitHub-Login: r-burns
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

Since this will cause a rebuild anyway, how about removing the top-level override and using python3 explicitly so the splicing works properly?
