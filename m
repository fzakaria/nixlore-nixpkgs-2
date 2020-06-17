From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] birdtray: fix qttranslations path
Date: Wed, 17 Jun 2020 07:39:46 +0000
Message-ID: <90585.rc441344016@nixpkgs.nixlore.dev>
In-Reply-To: <90585.patch.fd474c0e0c39@nixpkgs.nixlore.dev>
References: <90585@nixpkgs.nixlore.dev> <90585.patch.fd474c0e0c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90585#discussion_r441344016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/birdtray/fix-qttranslations-path.diff b/pkgs/applications/misc/birdtray/fix-qttranslations-path.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/birdtrayapp.cpp
> ++++ b/src/birdtrayapp.cpp
> +@@ -130,7 +130,7 @@ bool BirdtrayApp::loadTranslations() {
> +             [](QString path) { return path.append("/translations"); });
> +     QLocale locale = QLocale::system();
> +     bool success = loadTranslation(
> +-            qtTranslator, locale, "qt", {QLibraryInfo::location(QLibraryInfo::TranslationsPath)});
> ++            qtTranslator, locale, "qt", {QLatin1String("@qttranslations@/translations")});

This works, however I was wondering if there was a more general way for qt?

cc @ttuegel @schmittlauch
