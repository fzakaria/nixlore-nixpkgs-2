From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 27 Nov 2020 01:26:12 +0000
Message-ID: <97101.rc531304593@nixpkgs.nixlore.dev>
In-Reply-To: <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r531304593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -50,7 +61,7 @@ buildPythonPackage rec {
>      ${python.interpreter} setup.py install --skip-build --prefix=$out
>    '';
>  
> -  passthru = { inherit wxGTK; };
> +  passthru = { wxWidgets = if !stdenv.isDarwin then wxGTK else wxmac; };

```suggestion
  passthru = { wxWidgets = if stdenv.isDarwin then wxmac else wxGTK; };
```
