From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix(cemu): add ltcg, build with gcc9Stdenv
Date: Sat, 06 Nov 2021 15:44:57 +0000
Message-ID: <144889.rc744138518@nixpkgs.nixlore.dev>
In-Reply-To: <144889.r799454917@nixpkgs.nixlore.dev>
References: <144889@nixpkgs.nixlore.dev> <144889.r799454917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144889#discussion_r744138518
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cemu/ltcg.patch b/pkgs/applications/science/math/cemu/ltcg.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/gui/qt/CEmu.pro
> ++++ b/gui/qt/CEmu.pro
> +@@ -52,7 +52,7 @@ TEMPLATE = app
> + # Localization
> + TRANSLATIONS += i18n/fr_FR.ts i18n/es_ES.ts i18n/nl_NL.ts
> + 
> +-CONFIG += c++11 console
> ++CONFIG += c++11 console ltcg

This patch could be avoided by adding `"CONFIG+=ltcg"` in `qmakeFlags`
