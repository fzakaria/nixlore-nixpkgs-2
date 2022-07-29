From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: fixes for use with newer inkscape and python
Date: Fri, 29 Jul 2022 18:21:21 +0000
Message-ID: <183676.rc933516943@nixpkgs.nixlore.dev>
In-Reply-To: <183676.rc933514835@nixpkgs.nixlore.dev>
References: <183676@nixpkgs.nixlore.dev> <183676.rc933514835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183676#discussion_r933516943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
> @@ -18,6 +19,27 @@ buildPythonApplication rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/inkcut/inkcut/commit/d5d5d0ab3c588c576b668f4c7b07a10609ba2fd0.patch";
> +      hash = "sha256-szfiOujuV7OOwYK/OU51m9FK6dzkbWds+h0cr5dGIg4=";
> +    })
> +    # fix loading a document from stdin (as used from the extension)
> +    # https://github.com/inkcut/inkcut/issues/341
> +    (fetchpatch {
> +      url = "https://github.com/raboof/inkcut/commit/e2b618e6e21dc8b27bdbf94d938d29e395e01d0a.patch";

Its this a straight revert of https://github.com/raboof/inkcut/commit/748ab4157f87afec37dadd715094e87d02c9c739 ?
Then use the revert flag
