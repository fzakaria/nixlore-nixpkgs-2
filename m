From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Fri, 19 Aug 2022 04:27:24 +0000
Message-ID: <187303.c1220236280@nixpkgs.nixlore.dev>
In-Reply-To: <187303@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#issuecomment-1220236280
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
index 71956181242..646751b0577 100644
--- a/pkgs/applications/graphics/displaycal/default.nix
+++ b/pkgs/applications/graphics/displaycal/default.nix
@@ -45,9 +45,16 @@ buildPythonApplication rec {
 
   doCheck = false; # Tests try to access an X11 session.
 
+  # no idea why it looks there - symlink .json lang (everything)
   postInstall = ''
+    for x in $out/share/DisplayCAL/*; do
+      ln -s $x $out/lib/python3.10/site-packages/DisplayCAL
+    done
+
     for binary in "$out/bin/"*; do
-      wrapProgram "$binary" --prefix PATH : ${lib.makeBinPath [ argyllcms ]}
+      wrapProgram "$binary" \
+        --prefix PYTHONPATH : "$PYTHONPATH" \
+        --prefix PATH : ${lib.makeBinPath [ argyllcms ]}
     done
   '';
```

(thanks Microsoft GitHub for not allowing `*.patch` files to be uploaded 🙄)

After applying this patch, similar to the Python 2 version of DisplayCAL, I was able to get this to *mostly* work--at least the critical parts of measuring, calibrating, generating ICC profiles. I did have some residual errors when trying to load anything related to the file systems (such as deleting a profile from the UI or attempting to move the path it saves profiles to). I also do not claim to have any idea why these parts of the patch are needed because I'm 10 years removed from any sort of Python work so I don't know the ecosystem. I'm not a GTK or Gnome expert and don't know if the following problem is with the code, or my system setup.

```console
(.displaycal-wrapped:7566): GLib-GIO-ERROR **: 11:19:22.276: No GSettings schemas are installed on the system
fish: Job 1, 'result/bin/displaycal' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

A web search for the error brought up `nixpkgs` as the first match so possibly a similar issue. https://github.com/NixOS/nixpkgs/issues/72282
