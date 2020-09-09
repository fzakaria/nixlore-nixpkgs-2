From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: clean up
Date: Wed, 09 Sep 2020 08:54:28 +0000
Message-ID: <97161.c689426419@nixpkgs.nixlore.dev>
In-Reply-To: <97161@nixpkgs.nixlore.dev>
References: <97161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97161#issuecomment-689426419
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this didn't quite work as intended, it broke the digikam build:

```
--  ==> Graphviz Dot is found:     NO
-- Configuring done
CMake Error in core/app/CMakeLists.txt:
  Imported target "exiv2lib" includes non-existent path

    "/nix/store/qx8azn7x87g6w56j14cvhykfxqwv1vmf-exiv2-0.27.3/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

Apparently `exiv` still pretends that its `include` directory is in the `out` output. I don't know much about cmake, but it looks like this is specified in `exiv2.dev/lib/cmake/exiv2/exiv2Config.cmake`. Any idea why this is happening?
