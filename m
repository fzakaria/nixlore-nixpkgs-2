From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/66] python3Packages.treq: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:10 +0000
Message-ID: <601992.patch.ae705b979fae@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/ae705b979faef8a7c8e4400bd03f83af1e8ba873
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
index 29c65ae713d8..e87c6a7c3c0e 100644
--- a/pkgs/development/python-modules/treq/default.nix
+++ b/pkgs/development/python-modules/treq/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ twisted.optional-dependencies.tls;
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     httpbin
     twisted
