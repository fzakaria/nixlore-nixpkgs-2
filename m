From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Fri, 13 May 2022 19:54:49 +0000
Message-ID: <171640.rc872747192@nixpkgs.nixlore.dev>
In-Reply-To: <171640.rc872687794@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.rc872687794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r872747192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -115,6 +116,7 @@ in stdenv.mkDerivation rec {
>      libwebp
>      libheif
>      python
> +    python2Packages.pygtk

I think this will probably be necessary, since `nix-build -E '(import ./. {}).python2.withPackages (pp: [ (pp.pygtk.overrideAttrs (attrs: { outputs = ["out" "dev"]; })) ])'` does not include the pkg-config file. (Ideally, `python.withPackages` would produce a  `dev` output as well.)

But for now, if we decide to add pygtk explicitly, we should use the following variant to reduce the chance of inconsistency between `python2.pkgs` `python2Packages` when someone overrides one of them:

```suggestion
    python2.pkgs.pygtk # For pkg-config file, since the environment in `python` does not expose it.
```
