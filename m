From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Mon, 08 Feb 2021 20:27:24 +0000
Message-ID: <108750.rc572348285@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc572137318@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc572137318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r572348285
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,23 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config m4 makeWrapper imagemagick ];
>  
> -  buildInputs = [ wxGTK30 glib pcre ]
> -    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa;
> +  buildInputs = [ wxGTK30 glib pcre libuchardet spdlog xercesc fmt ] # base requirements of the build
> +    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa # some macintosh stuff

OK, trying to determine the correct package name now.
