From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retext: 7.2.3 -> 8.0.0
Date: Sat, 15 Oct 2022 14:56:08 +0000
Message-ID: <196122.rc996316830@nixpkgs.nixlore.dev>
In-Reply-To: <196122.patch.1e8a85f136a9@nixpkgs.nixlore.dev>
References: <196122@nixpkgs.nixlore.dev> <196122.patch.1e8a85f136a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196122#discussion_r996316830
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/retext/default.nix b/pkgs/applications/editors/retext/default.nix
> @@ -32,12 +32,12 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    pyqt6
>    ];
>  
>    postPatch = ''
>      # Remove wheel check
> -    sed -i -e '31,36d' setup.py
> +    sed -i -e '104,109d' setup.py
>    '';

I think using a patch is more maintainable because it will still apply if lines are inserted, it is easier to update and don't just silently break on updates:
```
patches = [ ./remove-wheel-check.patch ];
```
Save as `remove-wheel-check.patch`:
```
From f07d08d3056c46f62674f65eabae0efa2b65d681 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
Date: Sat, 15 Oct 2022 16:53:27 +0200
Subject: [PATCH] disable wheel check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
---
 setup.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/setup.py b/setup.py
index a9cae37..e0e1e5b 100755
--- a/setup.py
+++ b/setup.py
@@ -101,7 +101,7 @@ def run(self):
 
 		desktop_file_path = join(self.install_data, 'share', 'applications',
 		                         'me.mitya57.ReText.desktop')
-		if self.root and self.root.endswith('/wheel'):
+		if False and self.root and self.root.endswith('/wheel'):
 			# Desktop files don't allow relative paths, and we don't know the
 			# absolute path when building a wheel.
 			log.info('removing the .desktop file from the wheel')
-- 
2.37.3
```
