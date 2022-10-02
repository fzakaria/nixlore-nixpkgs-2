From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxPython: 4.2.0
Date: Sun, 02 Oct 2022 12:17:27 +0000
Message-ID: <193452.rc985230485@nixpkgs.nixlore.dev>
In-Reply-To: <193452.patch.fa9b6a0a9f3a@nixpkgs.nixlore.dev>
References: <193452@nixpkgs.nixlore.dev> <193452.patch.fa9b6a0a9f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193452#discussion_r985230485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.2.nix b/pkgs/development/python-modules/wxPython/4.2.nix
> @@ -0,0 +1,106 @@
> [...]
> +    ${python.interpreter} build.py -v build_wx dox etg --nodoc sip build_py
> +  '';
> +
> +  installPhase = ''
> +    ${python.interpreter} setup.py install --skip-build --prefix=$out
> +    wrapPythonPrograms
> +  '';
> +

```suggestion

  # https://github.com/NixOS/nixpkgs/issues/75759
  # https://github.com/wxWidgets/Phoenix/issues/1316
  doCheck = false;

```
