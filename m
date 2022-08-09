From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Tue, 09 Aug 2022 11:20:06 +0000
Message-ID: <185714.rc941215570@nixpkgs.nixlore.dev>
In-Reply-To: <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941215570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -93,6 +108,17 @@ stdenv.mkDerivation rec {
>        src = ./fdo-backend-path.patch;
>        wpebackend_fdo = libwpe-fdo;
>      })
> +  ] ++ [
> +    # https://bugs.webkit.org/show_bug.cgi?id=232934

Please include more detailed comments about what each patch does, otherwise I will remove them in the future when I notice the upstream issue is resolved and it builds on Linux without it:

```suggestion
    # Fix build without OpenGL (important on Darwin)
    # https://bugs.webkit.org/show_bug.cgi?id=232934
```
