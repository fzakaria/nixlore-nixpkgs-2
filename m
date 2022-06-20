From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etesync-dav: propagate requests[socks]
Date: Mon, 20 Jun 2022 20:01:42 +0000
Message-ID: <178358.patch.00ab7869569d@nixpkgs.nixlore.dev>
In-Reply-To: <178358@nixpkgs.nixlore.dev>
References: <178358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178358/commits/00ab7869569db63e4fc7a02655bcd630434400ef
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/etesync-dav/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 33201f273faa..0e57f5c480cb 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -52,7 +52,8 @@ in python.pkgs.buildPythonApplication rec {
     flask-wtf
     (python.pkgs.toPythonModule (radicale3.override { python3 = python; }))
     setuptools
-  ];
+  ]
+  ++ python.pkgs.requests.optional-dependencies.socks;
 
   doCheck = false;
 
