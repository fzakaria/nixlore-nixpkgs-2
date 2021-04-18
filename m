From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Sun, 18 Apr 2021 17:00:41 +0000
Message-ID: <119577.rc615426127@nixpkgs.nixlore.dev>
In-Reply-To: <119577.rc614458536@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev> <119577.rc614458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#discussion_r615426127
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
> @@ -11,6 +11,7 @@
>  , lxqt-build-tools
>  , openbox
>  , lxqtUpdateScript
> +, perl
>  }:
>  
>  mkDerivation rec {

@SuperSandro2000 do you mean something like the following (which also works)?

``` patch
diff --git a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
index 27fda636103..b7dff56774c 100644
--- a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
@@ -31,14 +31,22 @@ mkDerivation rec {
     qtbase
     glib
     pcre
-  ];
-
-  propagatedBuildInputs = [
     perl # needed by LXQtTranslateDesktop.cmake
   ];
 
   setupHook = ./setup-hook.sh;
 
+  postPatch = ''
+    # Explicitly define the perl binary location. Otherwise
+    # every package which uses lxqt-build-tools would have to find
+    # perl using cmake again, and for that it would need to depend on
+    # perl.
+
+    substituteInPlace cmake/modules/LXQtTranslateDesktop.cmake \
+      --replace "find_package(Perl REQUIRED)" "# find_package(Perl REQUIRED)" \
+      --replace "\''${PERL_EXECUTABLE}" "${perl}/bin/perl"
+  '';
+
   # We're dependent on this macro doing add_definitions in most places
   # But we have the setup-hook to set the values.
   postInstall = ''
-- 
2.31.1
```

I am not sure it is better than propagating the perl dependence, because it makes the nix expression a little more complicated. What do you think?
