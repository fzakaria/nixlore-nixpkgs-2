From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Thu, 06 Jan 2022 17:01:32 +0000
Message-ID: <150286.rc779700813@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.ca2311b625c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r779700813
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -0,0 +1,140 @@
> [...]
> +      --replace 'sip_dir = cfg.default_sip_dir' 'sip_dir = "${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"'
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +    "-DWITH_3D=True"
> +    "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
> +    "-DQSCI_SIP_DIR=${python3Packages.qscintilla-qt5}/share/sip/PyQt5"

```suggestion
    "-DQSCI_SIP_DIR=${python3Packages.qscintilla-qt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
```
Per #150595, now merged
