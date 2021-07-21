From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtscreen: unbreak
Date: Wed, 21 Jul 2021 23:13:48 +0000
Message-ID: <130989.rc674404117@nixpkgs.nixlore.dev>
In-Reply-To: <130989.patch.5871962ba579@nixpkgs.nixlore.dev>
References: <130989@nixpkgs.nixlore.dev> <130989.patch.5871962ba579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130989#discussion_r674404117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/virtscreen/default.nix b/pkgs/tools/admin/virtscreen/default.nix
> @@ -24,11 +35,21 @@ python3Packages.buildPythonApplication rec {
> [...]
> -      --replace "'GL'" "'${libGL}/lib/libGL${ext}'" \
> -  '';
> +  dontWrapQtApps = true;
> +
> +  makeWrapperArgs = [
> +    "\${qtWrapperArgs[@]}"
> +    # import Qt.labs.platform failed without this
> +    "--prefix QML2_IMPORT_PATH : ${libsForQt5.qtquickcontrols2.bin}/${qt5.qtbase.qtQmlPrefix}"

```suggestion
    "--prefix QML2_IMPORT_PATH : ${qt5.qtquickcontrols2.bin}/${qt5.qtbase.qtQmlPrefix}"
```
