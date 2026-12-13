From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] regclient: avoid sendfile in registry tests on darwin
Date: Sun, 13 Dec 2026 20:01:52 +0000
Message-ID: <601987.patch.9b6f708989ea@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/9b6f708989ead2cf7907d8611ff41597083cf0b5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regclient/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
index 22057b941ab1..4a3a270ee90d 100644
--- a/pkgs/by-name/re/regclient/package.nix
+++ b/pkgs/by-name/re/regclient/package.nix
@@ -64,6 +64,15 @@ buildGoModule (finalAttrs: {
     ''
   ) bins;
 
+  # Serving a file with sendfile(2) truncates the response after 512 bytes in
+  # the Darwin sandbox, which makes the registry tests retry until they time out
+  ${if stdenv.hostPlatform.isDarwin then "preCheck" else null} = ''
+    store=vendor/github.com/olareg/olareg/internal/store
+    chmod -R u+w $store
+    substituteInPlace $store/mem.go $store/dir.go \
+      --replace-fail 'return fh, nil' 'return struct{ io.ReadSeeker; io.Closer }{fh, fh}, nil'
+  '';
+
   checkFlags =
     let
       skip = [
