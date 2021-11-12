From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: fix localization
Date: Fri, 12 Nov 2021 08:35:27 +0000
Message-ID: <145470.rc748065343@nixpkgs.nixlore.dev>
In-Reply-To: <145470.rc747821329@nixpkgs.nixlore.dev>
References: <145470@nixpkgs.nixlore.dev> <145470.rc747821329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145470#discussion_r748065343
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

Well, what about `QLatin1String resourceDir = ...`?
