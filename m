From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lhs2tex: Build user's guide
Date: Fri, 21 Apr 2023 12:30:00 +0000
Message-ID: <227408.c1517762838@nixpkgs.nixlore.dev>
In-Reply-To: <227408@nixpkgs.nixlore.dev>
References: <227408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227408#issuecomment-1517762838
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the trial-and-error required to find out the right packages is rather … tedious. Especially for fonts-related packages where the error message bears no relation to the package name you need to include.

I got so far:
```
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f31162129a0..575b9f52814 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -746,7 +746,22 @@ self: super: {
   Southpaw = dontDistribute super.Southpaw;

   # Add pdflatex to let it build docs (ends up in lhs2tex.doc)
-  lhs2tex = addBuildTools [ pkgs.texlive.combined.scheme-full ] super.lhs2tex;
+  lhs2tex = addBuildTools [
+    (pkgs.texlive.combine { inherit (pkgs.texlive)
+      scheme-basic
+      koma-script
+      stmaryrd
+      paralist
+      relsize
+      psnfss
+      palatino
+      mathpazo
+      rsfs
+      ec
+      ;
+    })
+  ] super.lhs2tex;

   # https://ghc.haskell.org/trac/ghc/ticket/9825
   vimus = overrideCabal (drv: { broken = pkgs.stdenv.isLinux && pkgs.stdenv.isi686; }) super.vimus;
```
but it still tries to generate some files (that are present in the `-full` scheme, but I don’t know why):

```
(see the transcript file for additional information){/nix/store/cvyjh5ibckjfp2f
syz5mb1nsn82mxzjv-texlive-combined-2022-texmf/fonts/enc/dvips/lm/lm-rmtt.enc}{/
nix/store/cvyjh5ibckjfp2fsyz5mb1nsn82mxzjv-texlive-combined-2022-texmf/fonts/en
c/dvips/lm/lm-rm.enc}{/nix/store/cvyjh5ibckjfp2fsyz5mb1nsn82mxzjv-texlive-combi
ned-2022-texmf/fonts/enc/dvips/base/8r.enc}
kpathsea: Running mktexpk --mfmode / --bdpi 600 --mag 1+0/600 --dpi 600 tcrm0900
/nix/store/wh5793360vpvyf6xr4n538mf6yzzswk8-texlive-texlive-scripts-66570/scripts/texlive/mktexpk: line 123: mf: command not found
mktexpk: Mismatched mode ljfour and resolution 600; ignoring mode.
mkdir: cannot create directory ‘././homeless-shelter’: Permission denied
mktexpk: /nix/store/cvyjh5ibckjfp2fsyz5mb1nsn82mxzjv-texlive-combined-2022-texmf/web2c/mktexdir /homeless-shelter/.texlive2022/texmf-var/fonts/pk/ljfour/jknappen/ec failed.
kpathsea: Appending font creation commands to missfont.log.

!pdfTeX error: /nix/store/bfqag6y6n762lwfs6j1q28siawc2dr0c-texlive-combined-202
2/bin/pdflatex (file tcrm0900): Font tcrm0900 at 600 not found
 ==> Fatal error occurred, no output PDF file produced!
```

I’m let it sit, the chances someone actually finding the user guide in the `lhs2tex.doc` attribute, rather than online via google, are rather slim anyways.
