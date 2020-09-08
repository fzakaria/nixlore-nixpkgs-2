From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keysmith: replace hardcoded qt prefixes
Date: Tue, 08 Sep 2020 23:43:58 +0000
Message-ID: <97468.rc485254480@nixpkgs.nixlore.dev>
In-Reply-To: <97468.patch.36e42116249d@nixpkgs.nixlore.dev>
References: <97468@nixpkgs.nixlore.dev> <97468.patch.36e42116249d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97468#discussion_r485254480
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keysmith/default.nix b/pkgs/tools/security/keysmith/default.nix
> @@ -30,8 +30,8 @@ mkDerivation rec {
>    postInstall = ''
>      mv $out/bin/org.kde.keysmith $out/bin/.org.kde.keysmith-wrapped
>      makeWrapper $out/bin/.org.kde.keysmith-wrapped $out/bin/org.kde.keysmith \
> -      --set QML2_IMPORT_PATH "${lib.getLib kirigami2}/lib/qt-5.12.7/qml:${lib.getBin qtquickcontrols2}/lib/qt-5.12.7/qml:${lib.getBin qtdeclarative}/lib/qt-5.12.7/qml:${qtgraphicaleffects}/lib/qt-5.12.7/qml" \
> -      --set QT_PLUGIN_PATH "${lib.getBin qtbase}/lib/qt-5.12.7/plugins"
> +      --set QML2_IMPORT_PATH "${lib.getLib kirigami2}/${qtbase.qtQmlPrefix}:${lib.getBin qtquickcontrols2}/${qtbase.qtQmlPrefix}:${lib.getBin qtdeclarative}/${qtbase.qtQmlPrefix}:${qtgraphicaleffects}/${qtbase.qtQmlPrefix}" \
> +      --set QT_PLUGIN_PATH "${lib.getBin qtbase}/${qtbase.qtPluginPrefix}"

this shouldn't be needed anymore, because qt's `mkDerivaiton` automatically adds `wrapQtAppsHook` which will make a wrapper with these entries (as long as they're in buildInputs`)
