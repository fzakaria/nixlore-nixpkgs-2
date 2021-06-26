From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Sat, 26 Jun 2021 22:41:18 +0000
Message-ID: <123378.rc659233895@nixpkgs.nixlore.dev>
In-Reply-To: <123378.patch.52457525adde@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.patch.52457525adde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r659233895
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/veusz/default.nix b/pkgs/applications/graphics/veusz/default.nix
> @@ -39,7 +39,7 @@ python3Packages.buildPythonApplication rec {
>    setupPyBuildFlags = [
>      # --sip-dir does nothing here, but it should be the correct way to set the
>      # sip_dir, so I'm leaving it here for future versions
> -    "--sip-dir=${python3Packages.pyqt5}/share/sip"
> +    "--sip-dir=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"

```suggestion
```

Previously, I used the `substituteInPlace` because the build script ignored the `--sip-dir` flag. But now, the `--sip-dir` flag is not ignored, but we still need to override it because it does not end in `PyQt5`. I would be in favor of removing this flag, since the build works without it.
