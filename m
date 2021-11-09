From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid: 1.1.1 -> 1.2.0
Date: Tue, 09 Nov 2021 17:59:32 +0000
Message-ID: <145143.rc745873980@nixpkgs.nixlore.dev>
In-Reply-To: <145143.patch.943cfb9a2fd7@nixpkgs.nixlore.dev>
References: <145143@nixpkgs.nixlore.dev> <145143.patch.943cfb9a2fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145143#discussion_r745873980
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -36,20 +43,32 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      ${python3Packages.gbinder-python}
> +      ${python3Packages.pygobject3}
> +      ${python3Packages.pyclip}
> +      ${kmod}
> +      ${lxc}
> +      ${util-linux}
> +      ${which}
> +      ${xclip}"

```suggestion
    wrapPythonProgramsIn "$out/${python3Packages.python.sitePackages}" "${lib.concatStringsSep " " [
      "$out"
      python3Packages.gbinder-python
      python3Packages.pygobject3
      python3Packages.pyclip
      kmod
      lxc
      util-linux
      which
      xclip
   ]}
```
