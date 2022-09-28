From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Wed, 28 Sep 2022 02:42:02 +0000
Message-ID: <191829.rc981888520@nixpkgs.nixlore.dev>
In-Reply-To: <191829.patch.d33d55c2b2c0@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.patch.d33d55c2b2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r981888520
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
> @@ -1,22 +1,22 @@
> [...]
>    };
>  
>    patchPhase = ''
>      sed -i -e '/qmltermwidget/d' cool-retro-term.pro
>    '';
>  
> -  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols qtgraphicaleffects ];
> +  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols2 qtgraphicaleffects ];

This still needs `qtquickcontrols` on Darwin (in addition to `qtquickcontrols2`) or I get the error `qrc:/SettingsWindow.qml:25:1: module "QtQuick.Dialogs" is not installed`.

Not sure if this is a defect in Nixpkgs or Qt.
