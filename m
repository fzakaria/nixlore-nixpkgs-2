From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 19 Oct 2023 09:33:38 +0000
Message-ID: <260580.c1770431792@nixpkgs.nixlore.dev>
In-Reply-To: <260580@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#issuecomment-1770431792
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experimented with replacing the bundled dependencies and plugins. since it substantially simplifies the derivation. Unfortunately while this does not result in runtime errors, it seems to make Viber get stuck in a binding loop with the following message:

`qrc:/Resources/QMLLW/V2/LoginWizardV2.qml:612:5: QML LWDGetViberQRPopup: Binding loop detected for property "implicitHeight"`

I am unsure why this does not occur with the bundled dependencies, maybe a small difference in semantics between the Qt6 version in nixpkgs vs the bundled ones?

Edit: This is most likely a new Qt bug that is tracked [here](https://bugreports.qt.io/browse/QTBUG-117899?filter=-4&jql=text%20~%20%22binding%20loop%22%20order%20by%20created%20DESC). 

If the above issue is resolved, then we should be able to use the much simpler qt6-based derivation that removes the bundled dependencies. 

I also have another working version that wraps the executable in a FHS in order to fix the few remaining issues that occur due to hard-coded paths in the bundled binaries. This should be okay but I would prefer removing the bundled dependencies if possible.
