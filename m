From: "Rasmus Thomsen" <oss@cogitri.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] supergfxctl: init at 2.0.5
Date: Mon, 29 Nov 2021 00:26:51 +0000
Message-ID: <147786.patch.373110e226a1@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786/commits/373110e226a14058bb8014583653735340062eb6
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/supergfxctl/default.nix       | 43 +++++++++++++++++
 .../misc/supergfxctl/no-config-write.patch    | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/tools/misc/supergfxctl/default.nix
 create mode 100644 pkgs/tools/misc/supergfxctl/no-config-write.patch

diff --git a/pkgs/tools/misc/supergfxctl/default.nix b/pkgs/tools/misc/supergfxctl/default.nix
new file mode 100644
index 000000000000..cd10d9f8900a
--- /dev/null
+++ b/pkgs/tools/misc/supergfxctl/default.nix
@@ -0,0 +1,43 @@
+{ lib, rustPlatform, fetchFromGitLab, pkg-config, udev, kmod }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "supergfxctl";
+  version = "2.0.5";
+
+  src = fetchFromGitLab {
+    owner = "asus-linux";
+    repo = pname;
+    rev = version;
+    sha256 = "0qb7ysvbdk0jl26z5z887wf6zq0bsz3991hk2jbp4cxbifd2j8ph";
+  };
+
+  patches = [
+    ./no-config-write.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace data/supergfxd.service \
+      --replace /usr/bin $out/bin
+
+    substituteInPlace src/controller.rs \
+      --replace \"modprobe\" \"${kmod}/bin/modprobe\" \
+      --replace \"rmmod\" \"${kmod}/bin/rmmod\"
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  cargoHash = "sha256-qT6XRcfx9Zu0PnBxeTeqKv+PiX6tXJpJBdhSr7TjtXk=";
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+  # Use default phases since the build scripts install systemd services and udev rules too
+  buildPhase = "buildPhase";
+  installPhase = "installPhase";
+
+  meta = with lib; {
+    description = "Graphics switching tool";
+    homepage = "https://gitlab.com/asus-linux/supergfxctl";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.Cogitri ];
+  };
+}
diff --git a/pkgs/tools/misc/supergfxctl/no-config-write.patch b/pkgs/tools/misc/supergfxctl/no-config-write.patch
new file mode 100644
index 000000000000..3a986cef085f
--- /dev/null
+++ b/pkgs/tools/misc/supergfxctl/no-config-write.patch
@@ -0,0 +1,47 @@
+diff --git a/src/config.rs b/src/config.rs
+index 1967d2d..e385158 100644
+--- a/src/config.rs
++++ b/src/config.rs
+@@ -35,8 +35,6 @@ impl GfxConfig {
+     pub fn load(config_path: String) -> Self {
+         let mut file = OpenOptions::new()
+             .read(true)
+-            .write(true)
+-            .create(true)
+             .open(&config_path)
+             .unwrap_or_else(|_| panic!("The directory {} is missing", config_path)); // okay to cause panic here
+         let mut buf = String::new();
+@@ -44,12 +42,17 @@ impl GfxConfig {
+         if let Ok(read_len) = file.read_to_string(&mut buf) {
+             if read_len == 0 {
+                 config = Self::new(config_path);
+-            } else if let Ok(data) = serde_json::from_str(&buf) {
+-                config = data;
+-                config.config_path = config_path;
+             } else {
+-                warn!("Could not deserialise {}", config_path);
+-                panic!("Please remove {} then restart service", config_path);
++                match serde_json::from_str(&buf) {
++                    Ok(data) => {
++                        config = data;
++                        config.config_path = config_path;
++                    },
++                    Err(e) => {
++                        warn!("Could not deserialise {} due to error {}", config_path, e);
++                        panic!("Please remove {} then restart service", config_path);
++                    }
++                }
+             }
+         } else {
+             config = Self::new(config_path)
+@@ -78,9 +81,6 @@ impl GfxConfig {
+     }
+ 
+     pub fn write(&self) {
+-        let mut file = File::create(&self.config_path).expect("Couldn't overwrite config");
+-        let json = serde_json::to_string_pretty(self).expect("Parse config to JSON failed");
+-        file.write_all(json.as_bytes())
+-            .unwrap_or_else(|err| error!("Could not write config: {}", err));
++        println!("Won't write config since it's managed by nix.")
+     }
+ }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c79af200a9c5..d46b6dcc3ee2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35543,6 +35543,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
+  supergfxctl = callPackage ../tools/misc/supergfxctl { };
+
   dnstake = callPackage ../tools/networking/dnstake {};
 
   dnstracer = callPackage ../tools/networking/dnstracer {
