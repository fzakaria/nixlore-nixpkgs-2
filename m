From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] less: Use super.less instead of calling by-name
Date: Tue, 12 Sep 2023 18:30:19 +0000
Message-ID: <254801.patch.bf34ac4f46df@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/bf34ac4f46df0d1938418fc3ce88e02b16048c75
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce8f5de8fcfc..dd958c8aa7f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10011,7 +10011,7 @@ with pkgs;
 
   lesspipe = callPackage ../tools/misc/lesspipe { };
 
-  less = if stdenv.isFreeBSD then freebsd.less else callPackage ../by-name/le/less/package.nix { };
+  less = if stdenv.isFreeBSD then freebsd.less else super.less;
 
   liquidsoap = callPackage ../tools/audio/liquidsoap/full.nix {
     ffmpeg = ffmpeg-full;
