From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/firejail: DocBook -> CommonMark
Date: Sat, 02 Jan 2021 08:36:10 +0000
Message-ID: <108204.patch.1ab35425ee60@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204/commits/1ab35425ee6039537cbf07d1f298171d5abfe17f
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firejail.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index f752fa2da807..e15364964c2b 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -119,16 +119,14 @@ in {
     wrappedPackages = mkOption {
       type = with types; listOf package;
       default = [ ];
-      example = literalExample ''
+      example = literalExpression ''
         [ pkgs.mpv ]
       '';
-      description = ''
-        Put a package into <option>systemPackages</option>,
-        but wrap its binaries with firejail.
-        Compared to <option>wrappedBinaries</option>,
-        this e.g. has the advantage of providing desktop entries and icons.
-        However, you should be careful about using these packages'
-        libraries as they will not be wrapped.
+      description = lib.mdDoc ''
+        Put a package into `systemPackages`, but wrap its binaries with
+        firejail. Compared to `wrappedBinaries`, this e.g. has the advantage of
+        providing desktop entries and icons. However, you should be careful
+        about using these packages' libraries as they will not be wrapped.
       '';
     };
   };
