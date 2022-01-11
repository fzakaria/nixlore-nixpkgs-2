From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linux-rpi: 5.10.52 -> 5.10.89
Date: Tue, 11 Jan 2022 02:34:58 +0000
Message-ID: <154389.patch.87075ca62f99@nixpkgs.nixlore.dev>
In-Reply-To: <154389@nixpkgs.nixlore.dev>
References: <154389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154389/commits/87075ca62f9983eac277775c6e95ba97ab45ccbe
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 17d24c187d5a..d55c2da8ade9 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -2,8 +2,14 @@
 
 let
   # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
-  modDirVersion = "5.10.52";
-  tag = "1.20210805";
+
+  # rapsberrypi isn't super consistent about tagging firmware or linux releases.
+  # Use the raspberrypi/firmware "stable" branch, and the rev used for `raspberrypifw` and this url:
+  # https://github.com/raspberrypi/firmware/blob/{{raspberrypifw->src->rev}}/extra/git_hash
+  # At that the "stable" revision, that file has the contents we use for rev:
+  rev = "a0cc201e35c06dbd8d0dd4a025731988d52da87e";
+  tag = lib.substring 0 7 rev;
+  modDirVersion = "5.10.89";
 in
 lib.overrideDerivation (buildLinux (args // {
   version = "${modDirVersion}-${tag}";
@@ -12,8 +18,8 @@ lib.overrideDerivation (buildLinux (args // {
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "linux";
-    rev = tag;
-    sha256 = "1j71xblflslfi4c3zx2srw6fahnhp3bjx4yjfqrp39kzaa41ij0b";
+    rev = rev;
+    sha256 = "sha256-gsKP1SD2W7f5JEi75ary1b/8KMkp2S8Dre4dLJnX/To=";
   };
 
   defconfig = {
