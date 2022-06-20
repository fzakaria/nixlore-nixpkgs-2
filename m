From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etesync-dav: fixed `pkg_resources` import
Date: Mon, 20 Jun 2022 20:01:41 +0000
Message-ID: <178358.patch.c86e9ef3b34d@nixpkgs.nixlore.dev>
In-Reply-To: <178358@nixpkgs.nixlore.dev>
References: <178358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178358/commits/c86e9ef3b34d41ec722333c520269881787ecfd6
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/etesync-dav/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 42d16c3eaf81..33201f273faa 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -51,6 +51,7 @@ in python.pkgs.buildPythonApplication rec {
     flask
     flask-wtf
     (python.pkgs.toPythonModule (radicale3.override { python3 = python; }))
+    setuptools
   ];
 
   doCheck = false;
