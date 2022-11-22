From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamviewer: 15.29.7 -> 15.35.7
Date: Tue, 22 Nov 2022 13:19:47 +0000
Message-ID: <202323.rc1029317841@nixpkgs.nixlore.dev>
In-Reply-To: <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
References: <202323@nixpkgs.nixlore.dev> <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202323#discussion_r1029317841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -21,19 +39,36 @@ mkDerivation rec {
> [...]
> +    # remove all other folders except "qml" and "plugins" from the qml directory
> +    find $out/share/teamviewer/tv_bin/RTlib/qt -depth -maxdepth 1 -mindepth 1 -type d ! \( -name "qml" -o -name "plugins" \) -execdir rm -rf {} +
> +
> +    # keep "QtQuick" and "QtQuick.2" directory
> +    find $out/share/teamviewer/tv_bin/RTlib/qt/qml -depth -maxdepth 1 -mindepth 1 -type d ! \( -name "QtQuick" -o -name "QtQuick.2" \) -execdir rm -rf {} +
> +
> +    # delete all folders except "platforms" from the plugins directory
> +    # it contains libqxcb.so from qtbase which seems to be incompatible from our nixpkgs version

```suggestion
    # it contains libqxcb.so from qtbase which seems to be incompatible with our nixpkgs version
```
