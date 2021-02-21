From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Sun, 21 Feb 2021 06:21:47 +0000
Message-ID: <109841.rc579758227@nixpkgs.nixlore.dev>
In-Reply-To: <109841.rc579020008@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev> <109841.rc579020008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#discussion_r579758227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # https://github.com/mehcode/python-xmlsec/issues/84#issuecomment-632930116
> +  patches = [
> +    ./reset-lxml-in-tests.patch
> +  ];
> +
> +  buildInputs = [
> +    pkgs.xmlsec pkgs.libxslt pkgs.libxml2 pkgs.libtool

in ``pkgs/top-level/python-packages.nix``:
```nix
wxPython30 = callPackage ../development/python-modules/wxPython/3.0.nix {
  inherit (pkgs) libtool libxml2 pkg-config xmlsec;
};
```
