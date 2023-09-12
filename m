From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] less: use freebsd vendored version on freebsd
Date: Tue, 12 Sep 2023 18:29:51 +0000
Message-ID: <254801.patch.1379db0a8ca7@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/1379db0a8ca7fefe95a583fee57615dc48b13be2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6652943346b0..ce8f5de8fcfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10011,6 +10011,8 @@ with pkgs;
 
   lesspipe = callPackage ../tools/misc/lesspipe { };
 
+  less = if stdenv.isFreeBSD then freebsd.less else callPackage ../by-name/le/less/package.nix { };
+
   liquidsoap = callPackage ../tools/audio/liquidsoap/full.nix {
     ffmpeg = ffmpeg-full;
   };
