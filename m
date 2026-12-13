From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] minimal-bootstrap.python: set SOURCE_DATE_EPOCH
Date: Sun, 13 Dec 2026 04:53:47 +0000
Message-ID: <601679.patch.25022f65cd7b@nixpkgs.nixlore.dev>
In-Reply-To: <601679@nixpkgs.nixlore.dev>
References: <601679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601679/commits/25022f65cd7b57e8d1a78aaedb1f512dbdd2b104
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213045347.CtFYybNX9Te8kGt6nxVJRbhw5Y0iehFydfURkFe1JGg@z>

---
 pkgs/os-specific/linux/minimal-bootstrap/python/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/python/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/python/default.nix
index 0b870ca6d3d1..4883c9b0413e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/python/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/python/default.nix
@@ -78,6 +78,9 @@ bash.runCommand "${pname}-${version}"
     ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
 
     # Configure
+    # GCC takes __DATE__ and __TIME__, which Python embeds in its build
+    # information, from SOURCE_DATE_EPOCH.  The value is the one stdenv sets.
+    export SOURCE_DATE_EPOCH=315532800
     export C_INCLUDE_PATH="${zlib}/include"
     export LIBRARY_PATH="${zlib}/lib"
     export LDFLAGS="-L${zlib}/lib"
