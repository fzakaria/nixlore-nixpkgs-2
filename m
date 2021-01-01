From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Fri, 01 Jan 2021 04:38:27 +0000
Message-ID: <107845.rc550730090@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r550730090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openbabel-bindings/default.nix b/pkgs/development/python-modules/openbabel-bindings/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    BABEL_LIBDIR = "${openbabel}/openbabel/3.1.0";
> +    LD_LIBRARY_PATH = openbabel;
> +
> +    meta = {
> +      homepage = "http://openbabel.org/wiki/Main_Page";
> +      description = "Python bindings for openbabel";
> +      platforms = stdenv.lib.platforms.all;
> +      license = stdenv.lib.licenses.gpl2Plus;

```suggestion
    meta = with stdenv.lib; {
      homepage = "http://openbabel.org/wiki/Main_Page";
      description = "Python bindings for openbabel";
      platforms = platforms.all;
      license = licenses.gpl2Plus;
```
