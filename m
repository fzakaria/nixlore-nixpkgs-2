From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: 2.51a -> 2.53
Date: Fri, 28 Aug 2020 20:04:47 +0000
Message-ID: <93631.rc479510644@nixpkgs.nixlore.dev>
In-Reply-To: <93631.patch.5f29d7e9a55a@nixpkgs.nixlore.dev>
References: <93631@nixpkgs.nixlore.dev> <93631.patch.5f29d7e9a55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93631#discussion_r479510644
X-GitHub-Login: Moredread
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

If I understand it correctly, we only use this to create the patch and apply it afterwards to our own packaged mupdf with overrideAttrs.

I think it would be good to explicitly mention it here or above that the version it is applied to doesn't need to be the same.
