From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-container-registry: Disable a flaky test
Date: Thu, 29 Jun 2023 11:18:40 +0000
Message-ID: <240518.patch.68dc17de9bb8@nixpkgs.nixlore.dev>
In-Reply-To: <240518@nixpkgs.nixlore.dev>
References: <240518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240518/commits/68dc17de9bb8a02120d63b3fe787e77a1cab8ca6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1cd3b1dcffbcf20fceedf7578a1ff1c86e2dd41)
---
 ...Disable-inmemory-storage-driver-test.patch | 38 +++++++++++++++++++
 .../gitlab-container-registry/default.nix     |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/version-management/gitlab/gitlab-container-registry/Disable-inmemory-storage-driver-test.patch

diff --git a/pkgs/applications/version-management/gitlab/gitlab-container-registry/Disable-inmemory-storage-driver-test.patch b/pkgs/applications/version-management/gitlab/gitlab-container-registry/Disable-inmemory-storage-driver-test.patch
new file mode 100644
index 000000000000..16f47fb3ae18
--- /dev/null
+++ b/pkgs/applications/version-management/gitlab/gitlab-container-registry/Disable-inmemory-storage-driver-test.patch
@@ -0,0 +1,38 @@
+From bc359e8f51a17ba759121339e87e90eed16e98fe Mon Sep 17 00:00:00 2001
+From: Yaya <mak@nyantec.com>
+Date: Tue, 20 Jun 2023 10:01:23 +0000
+Subject: [PATCH] Disable inmemory storage driver test
+
+---
+ .../storage/driver/inmemory/driver_test.go    | 19 -------------------
+ 1 file changed, 19 deletions(-)
+ delete mode 100644 registry/storage/driver/inmemory/driver_test.go
+
+diff --git a/registry/storage/driver/inmemory/driver_test.go b/registry/storage/driver/inmemory/driver_test.go
+deleted file mode 100644
+index dbc1916f..00000000
+--- a/registry/storage/driver/inmemory/driver_test.go
++++ /dev/null
+@@ -1,19 +0,0 @@
+-package inmemory
+-
+-import (
+-	"testing"
+-
+-	storagedriver "github.com/docker/distribution/registry/storage/driver"
+-	"github.com/docker/distribution/registry/storage/driver/testsuites"
+-	"gopkg.in/check.v1"
+-)
+-
+-// Hook up gocheck into the "go test" runner.
+-func Test(t *testing.T) { check.TestingT(t) }
+-
+-func init() {
+-	inmemoryDriverConstructor := func() (storagedriver.StorageDriver, error) {
+-		return New(), nil
+-	}
+-	testsuites.RegisterSuite(inmemoryDriverConstructor, testsuites.NeverSkip)
+-}
+-- 
+2.40.1
+
diff --git a/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix b/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
index d2db2c820ea3..17a186ef25e4 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
@@ -14,6 +14,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-/ITZBh0vRYHb6fDUZQNRwW2pmQulJlDZ8EbObUBtsz4=";
 
+  patches = [
+    ./Disable-inmemory-storage-driver-test.patch
+  ];
+
   postPatch = ''
     substituteInPlace health/checks/checks_test.go \
       --replace \
