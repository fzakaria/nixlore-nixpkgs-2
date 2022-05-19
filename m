From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Thu, 19 May 2022 12:52:33 +0000
Message-ID: <172150.rc877017292@nixpkgs.nixlore.dev>
In-Reply-To: <172150.patch.133a1ac6e19f@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.patch.133a1ac6e19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r877017292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/maliit-framework/default.nix b/pkgs/applications/misc/maliit-framework/default.nix
> @@ -55,6 +55,24 @@ mkDerivation rec {
> [...]
> +    substituteInPlace src/maliit-plugins.pc.in \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_DATADIR@ @CMAKE_INSTALL_FULL_DATADIR@
> +    substituteInPlace src/maliit-server.pc.in \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_DATADIR@ @CMAKE_INSTALL_FULL_DATADIR@

```suggestion
    for file in common/maliit-framework.pc.in maliit-glib/maliit-glib.pc.in src/maliit-plugins.pc.in src/maliit-server.pc.in;
      substituteInPlace $file \
        --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
        --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
    done
```
