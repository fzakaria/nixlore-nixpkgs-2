From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling v4l-utils for aarch64 fails
Date: Tue, 19 Apr 2022 18:03:40 +0000
Message-ID: <166416.c1102936854@nixpkgs.nixlore.dev>
In-Reply-To: <166416@nixpkgs.nixlore.dev>
References: <166416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166416#issuecomment-1102936854
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the wrapQtAppsHook. I'm not really sure where exactly it's going wrong, but I have seen this issue in more places. It might be good to create a more generic issue about this at some point.

Removing makeWrapper from the qt-5 wrapper will fix this evaluation error, but will most probably break the wrapper.

```patch
diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 763bfc675cb..cde36ff8e7d 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -192,7 +192,7 @@ let
       } ../hooks/qmake-hook.sh;
 
       wrapQtAppsHook = makeSetupHook {
-        deps = [ self.qtbase.dev makeWrapper ]
+        deps = [ self.qtbase.dev ]
           ++ lib.optional stdenv.isLinux self.qtwayland.dev;
       } ../hooks/wrap-qt-apps-hook.sh;
     };
```

It does give an idea of where it's coming from though.

Do note that, after fixing the eval failure (somehow), it'll still fail to build on other things. So for now I think it's a good idea to use the override.
