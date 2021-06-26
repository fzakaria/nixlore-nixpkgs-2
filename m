From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Sat, 26 Jun 2021 22:37:14 +0000
Message-ID: <123378.rc659233544@nixpkgs.nixlore.dev>
In-Reply-To: <123378.patch.52457525adde@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.patch.52457525adde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r659233544
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/veusz/default.nix b/pkgs/applications/graphics/veusz/default.nix
> @@ -25,12 +25,12 @@ python3Packages.buildPythonApplication rec {
>      wrapQtApp "$out/bin/veusz"
>    '';
>  
> -  # For some reason, if sip5 is found on the PATH, the option --sip-dir is
> +  # For some reason, if sip6 is found on the PATH, the option --sip-dir is

```suggestion
  # because the sip path does not end in PyQt5, we cannot use the --sip-dir option to set it
  # see https://github.com/veusz/veusz/blob/53b99dffa999f2bc41fdc5335d7797ae857c761f/pyqtdistutils.py#L298
```

The comment is referencing sip5, not sip6, so if we change to sip4 it will no longer apply.

We still need the patch, but for other reasons: The sip dir does not end in PyQt5.
