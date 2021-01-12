From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babelfish: add meta.platforms
Date: Tue, 12 Jan 2021 20:38:33 +0000
Message-ID: <109178.patch.afb2191c5f47@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178/commits/afb2191c5f4707508000ae9d01bb6d869a2013b9
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, Hydra will not build it, and it won't be substitutable from
the cache.
---
 pkgs/shells/fish/babelfish.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
index bfe01740f140..d1bd6046d9c6 100644
--- a/pkgs/shells/fish/babelfish.nix
+++ b/pkgs/shells/fish/babelfish.nix
@@ -17,5 +17,6 @@ buildGoModule rec {
     homepage = "https://github.com/bouk/babelfish";
     license = licenses.mit;
     maintainers = with maintainers; [ bouk kevingriffin ];
+    platforms = platforms.unix;
   };
 }
