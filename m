From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ebook2cw: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:39:38 +0000
Message-ID: <602058.patch.d9453252dc30@nixpkgs.nixlore.dev>
In-Reply-To: <602058@nixpkgs.nixlore.dev>
References: <602058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602058/commits/d9453252dc30eda722e93666b9d56d980949d504
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eb/ebook2cw/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/eb/ebook2cw/package.nix b/pkgs/by-name/eb/ebook2cw/package.nix
index 467c44806b6f..cf4a6944fcde 100644
--- a/pkgs/by-name/eb/ebook2cw/package.nix
+++ b/pkgs/by-name/eb/ebook2cw/package.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext # msgfmt
+  ];
+
   buildInputs = [
     lame
     libvorbis
