From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/66] python3Packages.requests-hardened: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:16 +0000
Message-ID: <601992.patch.4fe4fe253601@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/4fe4fe2536010ba404eaac72b28e5a9496fba1b8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-hardened/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/requests-hardened/default.nix b/pkgs/development/python-modules/requests-hardened/default.nix
index b86c999a7ca4..416837031f96 100644
--- a/pkgs/development/python-modules/requests-hardened/default.nix
+++ b/pkgs/development/python-modules/requests-hardened/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage (finalAttrs: {
   build-system = [ uv-build ];
   dependencies = [ requests ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pproxy
     pytest-socket
