From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] rl-2311: add note about goPlatfrom
Date: Fri, 22 Sep 2023 20:44:03 +0000
Message-ID: <256761.patch.d23a2431c75d@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761/commits/d23a2431c75d95458d5eae3bf784376058cd0c2d
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index baf3b4d90220..4fbec6412b82 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -324,6 +324,12 @@ The module update takes care of the new config syntax and the data itself (user
   };
   ```
 
+- `GOOS`, `GOARCH` and other system-specific attributes exposed from `go`
+  package are considered to be an implementation detail and should not be used.
+  Packages using them should use `goPlatform.{build,host,target}.env` attribute
+  set that contains environment variables to build Go programs for
+  `stdenv.{build,host,target}Platform` respectively.
+
 - The `qemu-vm.nix` module by default now identifies block devices via
   persistent names available in `/dev/disk/by-*`. Because the rootDevice is
   identfied by its filesystem label, it needs to be formatted before the VM is
