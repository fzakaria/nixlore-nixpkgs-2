From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: 2.51a -> 2.53
Date: Sat, 29 Aug 2020 02:42:58 +0000
Message-ID: <93631.rc479597344@nixpkgs.nixlore.dev>
In-Reply-To: <93631.rc479510644@nixpkgs.nixlore.dev>
References: <93631@nixpkgs.nixlore.dev> <93631.rc479510644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93631#discussion_r479597344
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -11,44 +11,119 @@
> [...]
>    let
> -    #  The patches below were constructed by taking the files from k2pdfopt in
> -    #  the {mupdf,leptonica,tesseract}_mod/ directories, replacing the
> -    #  corresponding files in the respective source trees, resolving any errors
> -    #  with more recent versions of these depencencies, and running diff.
> -    mupdf_modded = mupdf.overrideAttrs (attrs: {
> -      patches = attrs.patches ++ [ ./mupdf.patch ]; # Last verified with mupdf 1.16.1
> +    # We use specific versions of these sources to match the versions used in the k2pdfopt source

That's correct. I've updated the comment here to emphasize this.
