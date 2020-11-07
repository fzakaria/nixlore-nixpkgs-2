From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] podman: Add patch for CVE-2020-14370
Date: Sat, 07 Nov 2020 17:07:44 +0000
Message-ID: <103093.patch.d3784204ba1a@nixpkgs.nixlore.dev>
In-Reply-To: <103093@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093/commits/d3784204ba1a6bbb0c0ebf89b706bda50c113112
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports the changes from upstream[1] to version 1.8.0.

Fixes #99829

[1]: https://github.com/containers/podman/commit/a7e864e6e7de894d4edde4fff00e53dc6a0b5074.patch
---
 .../podman/CVE-2020-14370.patch               | 26 +++++++++++++++++++
 .../virtualization/podman/default.nix         |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/virtualization/podman/CVE-2020-14370.patch

diff --git a/pkgs/applications/virtualization/podman/CVE-2020-14370.patch b/pkgs/applications/virtualization/podman/CVE-2020-14370.patch
new file mode 100644
index 000000000000..a8a735e9cd2b
--- /dev/null
+++ b/pkgs/applications/virtualization/podman/CVE-2020-14370.patch
@@ -0,0 +1,26 @@
+diff --git a/cmd/podman/shared/create.go b/cmd/podman/shared/create.go
+index 010c80373..562cc047b 100644
+--- a/cmd/podman/shared/create.go
++++ b/cmd/podman/shared/create.go
+@@ -826,15 +826,17 @@ func CreateContainerFromCreateConfig(r *libpod.Runtime, createConfig *cc.CreateC
+ 	return ctr, nil
+ }
+ 
+-var defaultEnvVariables = map[string]string{
+-	"PATH": "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
+-	"TERM": "xterm",
++func defaultEnvVariables() map[string]string {
++  return map[string]string {
++	  "PATH": "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
++	  "TERM": "xterm",
++  }
+ }
+ 
+ // EnvVariablesFromData gets sets the default environment variables
+ // for containers, and reads the variables from the image data, if present.
+ func EnvVariablesFromData(data *inspect.ImageData) map[string]string {
+-	env := defaultEnvVariables
++	env := defaultEnvVariables()
+ 	if data != nil {
+ 		for _, e := range data.Config.Env {
+ 			split := strings.SplitN(e, "=", 2)
diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index f4a810687812..cbc32a90f941 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -14,6 +14,10 @@ buildGoPackage rec {
     sha256 = "1rbapks11xg0vgl9m322mijirx0wm6c4yav8aw2y41wsr7qd7db4";
   };
 
+  patches = [
+    ./CVE-2020-14370.patch
+  ];
+
   goPackagePath = "github.com/containers/libpod";
 
   outputs = [ "bin" "out" "man" ];
