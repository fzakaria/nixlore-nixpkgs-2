From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.9.1 -> 1.10.0
Date: Fri, 09 Jun 2023 21:13:49 +0000
Message-ID: <236345.c1585135332@nixpkgs.nixlore.dev>
In-Reply-To: <236345@nixpkgs.nixlore.dev>
References: <236345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236345#issuecomment-1585135332
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more issue:
```sh
$ cat results/localsend/share/applications/localsend.desktop | grep Exec
Exec=$out/bin/localsend
```

Fix:
```diff
diff --git i/pkgs/applications/networking/localsend/default.nix w/pkgs/applications/networking/localsend/default.nix
index eb4b60ad5ee..5dfb520b557 100644
--- i/pkgs/applications/networking/localsend/default.nix
+++ w/pkgs/applications/networking/localsend/default.nix
@@ -29,7 +29,7 @@ let
       install -m 444 -D ${appimageContents}/org.localsend.localsend_app.desktop \
         $out/share/applications/${pname}.desktop
       substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace 'Exec=localsend_app' 'Exec=$out/bin/localsend'
+        --replace 'Exec=localsend_app' "Exec=$out/bin/localsend"

       install -m 444 -D ${appimageContents}/localsend.png \
         $out/share/icons/hicolor/256x256/apps/localsend.png
```
