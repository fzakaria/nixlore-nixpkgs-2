From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: normalise locale codeset names in supportedLocales
Date: Wed, 06 Jul 2022 16:51:30 +0000
Message-ID: <180368.c1176451900@nixpkgs.nixlore.dev>
In-Reply-To: <180368@nixpkgs.nixlore.dev>
References: <180368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180368#issuecomment-1176451900
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably broken for modern locales like `eo` that don't include `.UTF-8` in their names.

Using `replaceStrings` could be a alternative solution:
```
(builtins.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
```
