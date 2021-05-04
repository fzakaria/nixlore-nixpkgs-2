From: "wlib" <wlib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 2.4.2 -> 3.0.2
Date: Tue, 04 May 2021 04:07:29 +0000
Message-ID: <121623.c831670821@nixpkgs.nixlore.dev>
In-Reply-To: <121623@nixpkgs.nixlore.dev>
References: <121623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121623#issuecomment-831670821
X-GitHub-Login: wlib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied this:
```
47 | let
48 |   wxGTK-audacity = wxGTK.overrideAttrs (oldAttrs: rec {
49 | -     patches = (oldAttrs.patches or []) ++ [
50 | -       (fetchpatch {
51 | -         url = "https://github.com/wxWidgets/wxWidgets/compare/v3.1.3...audacity:07e7d832c7a337aedba3537b90b2c98c4d8e2985.patch";
52 | -         sha256 = "00sgc7amgmymlgx8l3m9ls0cghmnbcfwbnslikridw6vlsp0bg08";
53 | -         name = "audacity_wxWidgets_fixes.patch";
54 | -       })
55 | -     ];
49 | +     src = fetchFromGitHub {
50 | +       owner = "audacity";
51 | +       repo = "wxWidgets";
52 | +       rev = "07e7d832c7a337aedba3537b90b2c98c4d8e2985";
53 | +       sha256 = "1mawnkcrmqj98jp0jxlnh9xkc950ca033ccb51c7035pzmi9if9a";
54 | +       fetchSubmodules = true;
55 | +     };
56 |   });
57 | in
58 | stdenv.mkDerivation rec {
```

and got this error in the middle of compilation:
```
/build/source/src/FileNames.cpp:815:10: fatal error: /usr/include/linux/magic.h: No such file or directory
  815 | #include "/usr/include/linux/magic.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
