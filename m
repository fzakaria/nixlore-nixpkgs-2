From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: UI controls in the "preferences" pages are broken
Date: Mon, 11 Dec 2023 14:25:59 +0000
Message-ID: <248357.c1850186684@nixpkgs.nixlore.dev>
In-Reply-To: <248357@nixpkgs.nixlore.dev>
References: <248357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248357#issuecomment-1850186684
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for the pointer @antecrescent, very much appreciated!

Applying the following diff locally did seem to work! Within the anki theme, checkboxes seemed to toggle just fine after that, so it seems likely that's the culprit.

```diff
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -150,6 +150,7 @@ python3.pkgs.buildPythonApplication {

   buildInputs = [
     qt6.qtbase
+    qt6.qtsvg
   ] ++ lib.optional stdenv.isLinux qt6.qtwayland;
```

I'll open a PR shortly after clicking around a bit more and making sure all seems well with the anki theme

Edit: PR over here https://github.com/NixOS/nixpkgs/pull/273566
