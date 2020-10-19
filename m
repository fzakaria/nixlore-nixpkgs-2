From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] kdeFrameworks.plasma-framework: aligned with QtQuick 2.12
Date: Mon, 19 Oct 2020 19:54:01 +0000
Message-ID: <101078.rc508023268@nixpkgs.nixlore.dev>
In-Reply-To: <101078.patch.f868c68bba38@nixpkgs.nixlore.dev>
References: <101078@nixpkgs.nixlore.dev> <101078.patch.f868c68bba38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101078#discussion_r508023268
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/plasma-framework.nix b/pkgs/development/libraries/kde-frameworks/plasma-framework.nix
> @@ -18,4 +18,10 @@ mkDerivation {
>      qtquickcontrols2
>    ];
>    propagatedBuildInputs = [ kpackage kservice qtbase ];
> +  # align QtQuick usage with qt5.12, otherwise it will be unable to find certain components
> +  # see https://github.com/NixOS/nixpkgs/issues/98536
> +  postPatch = ''
> +    substituteInPlace src/declarativeimports/plasmaextracomponents/qml/ExpandableListItem.qml \
> +      --replace "import QtQuick 2.14" "import QtQuick 2.12"

Not really qualified to review this, but I'm pretty interested:
- Where does the 2.14 come from?
- Where does the 2.12 come from?
- Will this break on the next `libsForQt5 = libsForQt512` *and* `libsForQt5 = libsForQt514` bump?
- Should this be parametrized on some `${qt5.base.version}` to be more future proof?
