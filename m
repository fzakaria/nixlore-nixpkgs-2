From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Mon, 04 Jul 2022 16:33:24 +0000
Message-ID: <178171.rc913141328@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc913046767@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc913046767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r913141328
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -77,33 +97,69 @@ qtModule rec {
> [...]
> -    # drop UCHAR_TYPE override to fix build with system ICU
> -    (fetchpatch {
> -      url = "https://code.qt.io/cgit/qt/qtwebengine-chromium.git/patch/?id=75f0f4eb";
> -      stripLen = 1;
> -      extraPrefix = "src/3rdparty/";
> -      sha256 = "sha256-3aMcVXJg+v+UbsSO27g6MA6/uVkWUxyQsMD1EzlzXDs=";
> -    })
> +    ./patches/qtwebengine/0001-task_queue.py-add-jobclient.patch

i linked upstream issues in my first post

what is worse?

* wait for upstream
* overload nix build servers

to review my patches, you would have to review ...

* 300 lines in [tokenpool.py](https://github.com/milahu/gnumake-tokenpool/blob/main/py/src/gnumake_tokenpool/tokenpool.py)
* 260 lines in [tokenpool.js](https://github.com/milahu/gnumake-tokenpool/blob/main/js/src/gnumake-tokenpool/tokenpool.js)
* [tokenpool-gnu-make.cc](https://github.com/milahu/gnumake-tokenpool/blob/main/cc/src/tokenpool-gnu-make.cc) etc ...  
these are 99% copy-paste from the [tokenpool-master](https://github.com/stefanb2/ninja/tree/topic-tokenpool-master) fork via  [ninja-build/ninja#1139](https://github.com/ninja-build/ninja/issues/1139#issuecomment-461750356)

650 lines of patches

```
$ ( cd pkgs/development/libraries/qt-6/modules/patches/qtwebengine && wc -l * )
  129 0001-task_queue.py-add-jobclient.patch
   24 0002-build_inspector_overlay.py-fix-inherit-fds.patch
  282 0003-gn-add-jobclient.patch
   95 0004-node.py-add-debug.patch
  121 0005-mojom_parser.py-add-jobclient.patch
  651 total
```
