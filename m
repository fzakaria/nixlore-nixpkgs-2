From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: Refactor desktop item
Date: Wed, 23 Mar 2022 03:32:27 +0000
Message-ID: <165117.rc832815752@nixpkgs.nixlore.dev>
In-Reply-To: <165117.patch.965c88134613@nixpkgs.nixlore.dev>
References: <165117@nixpkgs.nixlore.dev> <165117.patch.965c88134613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165117#discussion_r832815752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -68,6 +71,27 @@ stdenv.mkDerivation rec {
> [...]
> +                                    "application/x-pdf"
> +                                  ];
> +                      categories = [ "Graphics" "Viewer" ];
> +                      keywords = [ "mupdf" "comic" "document" "ebook" "viewer"
> +                                   "cbz" "epub" "fb2" "pdf" "xps"
> +                                 ];
> +                    })
> +                 ];

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = pname;
      desktopName = pname;
      comment = meta.description;
      icon = "mupdf";
      exec = "${pname} %f";
      terminal = false;
      mimeTypes = [
        "application/epub+zip"
        "application/oxps"
        "application/pdf"
        "application/vnd.ms-xpsdocument"
        "application/x-cbz"
        "application/x-pdf"
      ];
      categories = [ "Graphics" "Viewer" ];
      keywords = [
        "mupdf" "comic" "document" "ebook" "viewer"
        "cbz" "epub" "fb2" "pdf" "xps"
      ];
    })
  ];
```
