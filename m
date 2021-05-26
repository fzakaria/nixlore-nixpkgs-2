From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.matplotlib: fix headless detection
Date: Wed, 26 May 2021 01:05:23 +0000
Message-ID: <124439.rc639332195@nixpkgs.nixlore.dev>
In-Reply-To: <124439.patch.7672576a0d11@nixpkgs.nixlore.dev>
References: <124439@nixpkgs.nixlore.dev> <124439.patch.7672576a0d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124439#discussion_r639332195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -62,8 +64,15 @@ buildPythonPackage rec {
> [...]
>        tcl_tk_cache = ''"${tk}/lib", "${tcl}/lib", "${lib.strings.substring 0 3 tk.version}"'';
>      in
> -    lib.optionalString enableTk
> -      "sed -i '/self.tcl_tk_cache = None/s|None|${tcl_tk_cache}|' setupext.py";
> +    lib.optionalString enableTk ''
> +      sed -i '/self.tcl_tk_cache = None/s|None|${tcl_tk_cache}|' setupext.py
> +    '' +
> +    lib.optionalString stdenv.isLinux ''

```suggestion
    '' + lib.optionalString stdenv.isLinux ''
```
