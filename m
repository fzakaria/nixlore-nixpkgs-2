From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Fri, 08 Jan 2021 08:49:28 +0000
Message-ID: <108750.rc553814184@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc553807471@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc553807471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r553814184
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,22 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake pkgconfig m4 makeWrapper imagemagick ];
>  
> -  buildInputs = [ wxGTK30 glib pcre ]
> -    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa;
> +  buildInputs = [ wxGTK30 glib pcre libuchardet spdlog xercesc fmt ] # base requirements of the build
> +    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa # some macintosh stuff

This is from existing code, I'd rather not change myself, even if syntax. I only added a comment because I wanted to add optional packages as a separate batch.
