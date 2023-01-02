From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: add pkg-config to evdev-sys
Date: Mon, 02 Jan 2023 00:59:48 +0000
Message-ID: <208695.patch.fe2eb9cb0a96@nixpkgs.nixlore.dev>
In-Reply-To: <208695@nixpkgs.nixlore.dev>
References: <208695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208695/commits/fe2eb9cb0a967530dab022ea3f36843aae3662e2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index cc6abdb90d3b..c4b380aa0b7f 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -81,6 +81,7 @@ in
   };
 
   evdev-sys = attrs: {
+    nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libevdev ];
   };
 
