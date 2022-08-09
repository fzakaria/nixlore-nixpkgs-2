From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Tue, 09 Aug 2022 11:29:45 +0000
Message-ID: <185714.rc941224873@nixpkgs.nixlore.dev>
In-Reply-To: <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941224873
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -93,6 +108,17 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ [
> +    # https://bugs.webkit.org/show_bug.cgi?id=232934
> +    (fetchpatch {
> +      url = "https://git.yoctoproject.org/poky/plain/meta/recipes-sato/webkit/webkitgtk/0001-Fix-build-without-opengl-or-es.patch";
> +      sha256 = "sha256-9MUDNTda2yxo5knhBKu2PQXNASgTW2Z7H4F0aFt4b0Q=";
> +    })
> +    # https://bugs.webkit.org/show_bug.cgi?id=126433
> +    ./fix-conflicting-types-on-darwin.patch

```suggestion

    # Fix conflicting types on Darwin.
    # https://bugs.webkit.org/show_bug.cgi?id=126433
    # This was reverted and replaced by a different fix in
    # https://github.com/WebKit/WebKit/commit/ec643c6f6dd5c3d4702847cb79965029095ce024
    # but it does not work because of ???
    (fetchpatch {
      url = "https://github.com/WebKit/WebKit/commit/68822eb73f2cdd843dbe6bdd346e7268b279650b.patch";
      sha256 = "";
      excludes = [
        "Source/JavaScriptCore/ChangeLog"
      ];
    })
```
