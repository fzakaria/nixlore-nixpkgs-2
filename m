From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Fri, 08 Jan 2021 08:34:49 +0000
Message-ID: <108750.rc553807514@nixpkgs.nixlore.dev>
In-Reply-To: <108750.patch.b65937c8c492@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.patch.b65937c8c492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r553807514
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ++ [ openssl libssh samba /*aka smbclient*/ neon libnfs libarchive ]; # optional feature packages, like protocol support for Network panel, or archive formats
```
