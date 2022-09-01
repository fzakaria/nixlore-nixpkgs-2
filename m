From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-desktop: work around broken resolutions
Date: Thu, 01 Sep 2022 10:09:25 +0000
Message-ID: <189239.patch.97400f89430c@nixpkgs.nixlore.dev>
In-Reply-To: <189239@nixpkgs.nixlore.dev>
References: <189239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189239/commits/97400f89430c0754d024c6ee598366e9118e8a86
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/element/element-desktop.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index e2370c357c06..fb8fe8d233ed 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -39,6 +39,8 @@ mkYarnPackage rec {
     sha256 = pinData.desktopYarnHash;
   };
 
+  packageResolutions = (builtins.fromJSON (builtins.readFile ./element-desktop-package.json)).resolutions;
+
   nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.isDarwin [ desktopToDarwinBundle ];
 
   inherit seshat;
