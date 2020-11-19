From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 19 Nov 2020 05:45:06 +0000
Message-ID: <98541.c730144202@nixpkgs.nixlore.dev>
In-Reply-To: <98541@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#issuecomment-730144202
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tested this with `qt5.qtwebengine` (qtwebengine-5.12.7) on macOS BigSur (x86_64). Fails with:
> 
> ```
> ninja: error: '../../../../../../../../../../../usr/lib/libsandbox.1.dylib', needed by 'obj/components/cdm/renderer/librenderer.a', missing and no known rule to make it
> ```
> 
> @thefloweringash: It looks like pkgs/development/libraries/qt-5/5.12/qtbase.patch.d/0015-qtbase-tbd-frameworks.patch doesn't catch this

This is an explicit impure reference in qtwebengine itself. This should probably be a library in the `pkgs/os-specific/darwin` directory. Since I missed it from the stubs, we'll need to add it there first, and then wrap it as a library. See https://github.com/NixOS/darwin-stubs/pull/3.
