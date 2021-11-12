From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: fix localization
Date: Fri, 12 Nov 2021 07:25:28 +0000
Message-ID: <145470.rc748029462@nixpkgs.nixlore.dev>
In-Reply-To: <145470.rc747821329@nixpkgs.nixlore.dev>
References: <145470@nixpkgs.nixlore.dev> <145470.rc747821329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145470#discussion_r748029462
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qmapshack/fix-qttranslations-path.patch b/pkgs/applications/gis/qmapshack/fix-qttranslations-path.patch
> @@ -0,0 +1,74 @@
> [...]
> +--- i/src/qmapshack/setup/CAppSetupLinux.cpp
> ++++ w/src/qmapshack/setup/CAppSetupLinux.cpp
> +@@ -30,7 +30,7 @@ void CAppSetupLinux::initQMapShack()
> +     prepareGdal("", "");
> + 
> +     // setup translators
> +-    QString resourceDir = QLibraryInfo::location(QLibraryInfo::TranslationsPath);
> ++    QString resourceDir = QLatin1String("@qttranslations@/translations");

Docs says:
> **Note:** QLatin1String can still be more efficient than QStringLiteral when the string is passed to a function that has an overload taking QLatin1String and this overload avoids conversion to QString.

Anyway, I don't think it's really important in our case.
