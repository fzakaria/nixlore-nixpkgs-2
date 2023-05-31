From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nyxt: 2.2.4 -> 3.1.0
Date: Wed, 31 May 2023 16:46:25 +0000
Message-ID: <235095.c1570573142@nixpkgs.nixlore.dev>
In-Reply-To: <235095@nixpkgs.nixlore.dev>
References: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095#issuecomment-1570573142
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got it to work by registering systems as [immutable](https://asdf.common-lisp.dev/asdf.html#index-register_002dimmutable_002dsystem-1), I picked this up from [upstream](https://github.com/atlas-engineer/nyxt/blob/c8183c0d8a0a534ae3f71f2ed95ccb21f5f3d11d/libraries/nasdf/systems.lisp#L26-L37):


```patch
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -430,13 +430,10 @@ let
       pkgs.gnome.adwaita-icon-theme
     ];
 
-    postConfigure = ''
-      export CL_SOURCE_REGISTRY=$CL_SOURCE_REGISTRY:$(pwd)//
-    '';
-
     buildScript = pkgs.writeText "build-nyxt.lisp" ''
       (load "${super.nyxt.asdfFasl}/asdf.${super.nyxt.faslExt}")
       (asdf:load-system :nyxt/gi-gtk-application)
+      (map () 'asdf:register-immutable-system (asdf:already-loaded-systems))
       (sb-ext:save-lisp-and-die "nyxt" :executable t
                                        #+sb-core-compression :compression
                                        #+sb-core-compression t

```

I don't know which approach is better though, appending to CL_SOURCE_REGISTRY or registering systems as immutable. Probably we should use whichever and we'll see if issues come up.
