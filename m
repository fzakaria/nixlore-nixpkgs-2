From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "Merge pull request #235852 from thoughtpolice/nixpkgs/gvisor-update"
Date: Thu, 08 Jun 2023 22:14:16 +0000
Message-ID: <236748.patch.cbf5bf89d556@nixpkgs.nixlore.dev>
In-Reply-To: <236748@nixpkgs.nixlore.dev>
References: <236748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236748/commits/cbf5bf89d556e38710f3622d540e890e29696a10
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3ea10b9d2c39d59533eded44818694b479f1a3a1, reversing
changes made to 9688969ecbbacf510d622a30fec715942a6159bb.

These changes weren't ready yet -- they cause a failure in the NixOS
gvisor test, but I didn't mark the PR as a draft.
---
 .../virtualization/gvisor/default.nix         | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
index f97be741af7f..a07c98be49f5 100644
--- a/pkgs/applications/virtualization/gvisor/default.nix
+++ b/pkgs/applications/virtualization/gvisor/default.nix
@@ -9,31 +9,20 @@
 
 buildGoModule rec {
   pname = "gvisor";
-  version = "20230529.0";
+  version = "20221102.1";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
-  #
   # For updates, you should stick to the commits labeled "Merge release-** (automated)"
-  # Make sure to check that the tagged commit for a release aligns with the version in
-  # the message for good measure; e.g. the commit
-  #
-  #     142d38d770a07291877dc0d50b88b719dbef76dc is "Merge release-20230522.0-11-g919cfd12b (automated)"
-  #
-  # on the 'go' branch. But the mentioned commit, 919cfd12b..., is actually tagged as release-20230529.0
-  #
-  #    https://github.com/google/gvisor/releases/tag/release-202329.0
-  #
-  # Presumably this is a result of the release process. Handle with care.
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "142d38d770a07291877dc0d50b88b719dbef76dc";
-    hash = "sha256-Ukcjlz/6iUmDAUpQpIVfZHKbwK90Mt6fukcFaw64hQI=";
+    rev = "bf8eeee3a9eb966bc72c773da060a3c8bb73b8ff";
+    sha256 = "sha256-rADQsJ+AnBVlfQURGJl1xR6Ad5NyRWSrBSpOFMRld+o=";
   };
 
-  vendorHash = "sha256-COr47mZ4tsbzMjkv63l+fexo0RL5lrBXeewak9CuZVk=";
+  vendorSha256 = "sha256-iGLWxx/Kn1QaJTNOZcc+mwoF3ecEDOkaqmA0DH4pdgU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
