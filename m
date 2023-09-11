From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb2: fix build with rust 1.72.0
Date: Mon, 11 Sep 2023 22:41:45 +0000
Message-ID: <254635.patch.5421fb0abc01@nixpkgs.nixlore.dev>
In-Reply-To: <254635@nixpkgs.nixlore.dev>
References: <254635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254635/commits/5421fb0abc01118acdd8c8bc6e6c38c9ecef7493
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#253877
---
 pkgs/servers/nosql/influxdb2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
index 6a78aa70ee60..96fad4bafe24 100644
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ b/pkgs/servers/nosql/influxdb2/default.nix
@@ -40,6 +40,10 @@ let
       rev = "v${libflux_version}";
       sha256 = "sha256-Xmh7V/o1Gje62kcnTeB9h/fySljhfu+tjbyvryvIGRc=";
     };
+    # since rust 1.72.0: error: private item shadows public glob re-export
+    postPatch = ''
+      substituteInPlace flux/src/lib.rs --replace "deny(warnings, " "deny("
+    '';
     sourceRoot = "${src.name}/libflux";
     cargoSha256 = "sha256-9rPW0lgi3lXJARa1KXgSY8LVJsoFjppok5ODGlqYeYw=";
     nativeBuildInputs = [ rustPlatform.bindgenHook ];
