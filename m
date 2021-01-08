From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Fri, 08 Jan 2021 08:51:36 +0000
Message-ID: <108750.rc553815166@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc553807514@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc553807514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r553815166
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,22 @@
> [...]
>  
>    nativeBuildInputs = [ cmake pkgconfig m4 makeWrapper imagemagick ];
>  
> -  buildInputs = [ wxGTK30 glib pcre ]
> -    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa;
> +  buildInputs = [ wxGTK30 glib pcre libuchardet spdlog xercesc fmt ] # base requirements of the build
> +    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa # some macintosh stuff
> +    ++ [ openssl libssh samba/*aka smbclient*/ neon libnfs libarchive ]; # optional feature packages, like protocol support for Network panel, or archive formats

This was intentional, cmake wants `smbclient`, `smbclient` is an alias for `samba`. With a space it looks as if a few packages in the list are commented out. If it looks weird without a space, I'd just remove the comment, what do you think?
