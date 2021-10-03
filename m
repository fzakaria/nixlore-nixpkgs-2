From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Sun, 03 Oct 2021 17:58:32 +0000
Message-ID: <136998.rc720864456@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc720022361@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc720022361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r720864456
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    url = "https://jdownloader.org/_media/vote/trazo.png";
> +    sha256 = "3ebab992e7dd04ffcb6c30fee1a7e2b43f3537cb2b22124b30325d25bffdac29";
> +  };
> +
> +  wrapper = writeScript "jdownloader" ''
> +    #! ${stdenv.shell}
> +    PATH=${lib.makeBinPath [ jre coreutils ]}
> +    JDJAR=''${XDG_DATA_HOME:-$HOME/.local/share}/jdownloader/JDownloader.jar

> at the end of the day, there will still be some binary blobs (`*.jar` files with closed source), so jdownloader has license `unfree`

yepp
```
Compiling 4610 source files to /build/jdownloader/bin
/build/jdownloader/src/jd/plugins/AccountInfo.java:267: error: cannot find symbol
        final long serverTime = br.getCurrentServerTime(-1);
                                  ^
  symbol:   method getCurrentServerTime(int)
  location: variable br of type Browser
```
jdownloader requires closed sources:
```
JDClosed
JDownloaderServerOptions
UpdateClientV2
JDownloaderUpdater
```
per [jdownloader/build/newBuild/build.xml](https://github.com/mirror/jdownloader/blob/master/build/newBuild/build.xml)

i want to patch the myjdownloaderclient ...
in headless mode, jdownloader requires a valid account for myjdownloader

jd ignores json config
i have not-yet found a way to use a self-hosted api server, or to disable this completely ...
so much for "untrusted" software

relevant configkey is [serverhost](https://github.com/mirror/jdownloader/blob/1319dcb620976270cab3c32aedf54e2c3b0884dd/src/org/jdownloader/api/myjdownloader/MyJDownloaderSettings.java#L34) (default `api.jdownloader.org`) in `cfg/org.jdownloader.api.myjdownloader.MyJDownloaderSettings.json`
but jd always says
```
|---------------------------Headless Information-------------------------------
|       MyJDownloader
|       Your 'My JDownloader' logins are not correct. 
|       Please check username/email and password!
|       Enter y -> Enter Logins
|       Enter n -> Exit JDownloader
```
so im back to [binary patching](https://github.com/Col-E/Recaf) ... or `pyLoad`

**binary patching - its simple, its fun**

let jd update, to download jar files
get Core.jar from approot
open [recaf](https://github.com/milahu/nur-packages/blob/master/pkgs/recaf-bin/default.nix)
open Core.jar
classes > org > jd > api > myjd > myjdcontroller
Ctrl+F for: boolean isAlwaysConnectRequired

[edit the assembler code](https://www.coley.software/Recaf-documentation/use-assembler.html#one-line-source-level-expressions-can-be-directly-written-and-translated-to-bytecode)
```diff
 DEFINE PUBLIC FINAL isAlwaysConnectRequired()Z
 A:
 LINE A 105
-INVOKESTATIC org/appwork/utils/Application.isHeadless()Z
-IRETURN
+EXPR return false;
 B:
```
Ctrl+S, file > export > export to Core.patched.jar

in jd approot, replace Core.jar with Core.patched.jar

now, jd starts in headless mode, without requiring myjd login
