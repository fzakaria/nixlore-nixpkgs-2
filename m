From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 22:47:47 +0000
Message-ID: <156274.rc791213694@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r791213694
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,87 +1,42 @@
> [...]
> +    longDescription = ''
> +    PDF Studio is an easy to use, full-featured PDF editing software. This is the standard/pro edition, which requires a license. For the free PDF Studio Viewer see the package pdfstudioviewer.
> +    '';
> +    extraBuildInputs = [
> +      libgccjit #for libstdc++.so.6 and libgomp.so.1
> +    ];
> +    src = fetchurl {
> +      url = "https://download.qoppa.com/${pname}/v${year}/PDFStudio_v${

Maybe a small function that returns the url for both programs might be useful, since they pretty much share the same url. It looks a bit repetitive to me now, with how many lines it takes

That's in no way a blocker for this to be merged though, i think it would just be nice.
