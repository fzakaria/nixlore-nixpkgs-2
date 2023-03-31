From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator-qt6: init at 9.0.2
Date: Fri, 31 Mar 2023 22:09:37 +0000
Message-ID: <223216.rc1154946324@nixpkgs.nixlore.dev>
In-Reply-To: <223216.patch.d20c12ec43f2@nixpkgs.nixlore.dev>
References: <223216@nixpkgs.nixlore.dev> <223216.patch.d20c12ec43f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223216#discussion_r1154946324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/qt6.nix b/pkgs/development/tools/qtcreator/qt6.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "qtcreator";
> +  version = "9.0.2";
> +  baseVersion = builtins.concatStringsSep "." (lib.take 2 (builtins.splitVersion version));
> +
> +  src = fetchurl {
> +    url = "https://download.qt.io/official_releases/${pname}/${baseVersion}/${version}/qt-creator-opensource-src-${version}.tar.xz";

```suggestion
    url = "https://download.qt.io/official_releases/qtcreator/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
```
