From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CuteMarkEd-NG: init at unstable-2021-07-29
Date: Mon, 18 Jul 2022 09:39:56 +0000
Message-ID: <178740.rc923149409@nixpkgs.nixlore.dev>
In-Reply-To: <178740.rc914605715@nixpkgs.nixlore.dev>
References: <178740@nixpkgs.nixlore.dev> <178740.rc914605715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178740#discussion_r923149409
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/cutemarked-ng/default.nix b/pkgs/applications/office/cutemarked-ng/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "unstable-2021-07-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "Waqar144";
> +    repo = pname;
> +    rev = "9431ac603cef23d6f29e51e18f1eeee156f5bfb3";
> +    sha256 = "sha256-BiF63o/XbnUvDBGX2lGTb2Ht589bHcc31UcyXfPhC/c=";
> +    fetchSubmodules = true;

We need patch the following code to remove the dependency on  vendored  library.
And upstream should be reluctant to merge this patch.
```
app/app.pro
43:include(../3rdparty/qmarkdowntextedit/qmarkdowntextedit.pri)
44:include(../3rdparty/hunspell/hunspell.pri)

app/cutemarkdownhighlighter.h
22:#include "../3rdparty/qmarkdowntextedit/markdownhighlighter.h"

test/integration/integration.pro
64:INCLUDEPATH += $$PWD/../../3rdparty/
65:DEPENDPATH += $$PWD/../../3rdparty/

app-static/app-static.pro
16:INCLUDEPATH += $$PWD/../3rdparty/md4c/src
38:    $$PWD/../3rdparty/md4c/src/md4c.c \
39:    $$PWD/../3rdparty/md4c/src/entity.c \
40:    $$PWD/../3rdparty/md4c/src/md4c-html.c
68:    $$PWD/../3rdparty/md4c/src/md4c.h \
69:    $$PWD/../3rdparty/md4c/src/entity.h \
70:    $$PWD/../3rdparty/md4c/src/md4c-html.h

```
