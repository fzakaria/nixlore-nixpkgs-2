From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: fixes for use with newer inkscape and python
Date: Fri, 29 Jul 2022 18:17:30 +0000
Message-ID: <183676.rc933514412@nixpkgs.nixlore.dev>
In-Reply-To: <183676.patch.cde95b8a3e47@nixpkgs.nixlore.dev>
References: <183676@nixpkgs.nixlore.dev> <183676.patch.cde95b8a3e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183676#discussion_r933514412
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
> @@ -18,6 +19,27 @@ buildPythonApplication rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/raboof/inkcut/commit/e2b618e6e21dc8b27bdbf94d938d29e395e01d0a.patch";
> +      hash = "sha256-nVlHUFk8jAIah6uWDIywLu89g2atP4Yt//4EHZiIGMc=";
> +    })
> +    # fix distutils deprecation error
> +    # https://github.com/inkcut/inkcut/pull/343
> +    (fetchpatch {
> +      url = "https://github.com/raboof/inkcut/commit/9fb95204981bcc51401a1bc10caa02d1fae0d6cb.patch";

```suggestion
      url = "https://github.com/inkcut/inkcut/commit/9fb95204981bcc51401a1bc10caa02d1fae0d6cb.patch";
```
