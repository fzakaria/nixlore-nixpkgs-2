From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.11.0 -> 4.12.4
Date: Sun, 09 Aug 2020 12:10:21 +0000
Message-ID: <95002.rc467576087@nixpkgs.nixlore.dev>
In-Reply-To: <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
References: <95002@nixpkgs.nixlore.dev> <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95002#discussion_r467576087
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -51,13 +52,16 @@ mkDerivation rec {
>  
>    installFlags = [ "INSTALL_ROOT=$(out)" ] ++ optional withDocumentation "install_docs";
>  
> -  preConfigure = ''
> +  preConfigure = ''                                                                                                                                                                                                                                     
> +    substituteInPlace src/libs/libs.pro \                                                                                                                                                                                                               
> +      --replace '$$[QT_INSTALL_QML]/QtQuick/Controls' '${qtquickcontrols}/${qtbase.qtQmlPrefix}/QtQuick/Controls'

a use of `$$[QT_INSTALL_QML]` (which doesn't exist in that form) was added to `libs.pro`, the fix is the same as for `plugins.pro` on the lines below
