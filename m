From: =?utf-8?q?Micha=C5=82_Mieszczak?= <michal@mieszczak.com.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: init at 4.36.2
Date: Wed, 06 Jul 2022 19:16:59 +0000
Message-ID: <180381.patch.81557e19e27d@nixpkgs.nixlore.dev>
In-Reply-To: <180381@nixpkgs.nixlore.dev>
References: <180381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180381/commits/81557e19e27dd8ed5260a1b28b5f5d2b1f4cdacb
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/default.nix | 45 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/servers/authelia/default.nix

diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
new file mode 100644
index 000000000000..fe4dda2cf5a4
--- /dev/null
+++ b/pkgs/servers/authelia/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, lib, fetchzip, autoPatchelfHook, ... }:
+
+let
+  name = "authelia";
+  pname = "${name}-bin";
+  version = "4.36.2";
+
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  platform = {
+    x86_64-linux = "linux-amd64";
+    aarch64-linux = "linux-arm64";
+  }.${system} or throwSystem;
+
+  sha256 = {
+    x86_64-linux = "l7VKO28mcGqho2WiMzvRSmQ9PZaKKZs+vLOigVhqCjk=";
+    aarch64-linux = "8oQlGjaiLTuWq9KR4TQQYs3QZmK4pZlm/Omcpu/h/Yo=";
+  }.${system} or throwSystem;
+in
+stdenv.mkDerivation {
+  inherit pname;
+  inherit version;
+
+  src = fetchzip {
+    url = "https://github.com/${name}/${name}/releases/download/v${version}/${name}-v${version}-${platform}.tar.gz";
+    inherit sha256;
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    install -m 755 -D ${name}-${platform} $out/bin/authelia
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.authelia.com/";
+    description = "The Single Sign-On Multi-Factor portal for web apps";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6242b1ec4f96..603f80c868c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21950,6 +21950,8 @@ with pkgs;
   atlassian-crowd = callPackage ../servers/atlassian/crowd.nix { };
   atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
 
+  authelia-bin = callPackage ../servers/authelia { };
+
   cadvisor = callPackage ../servers/monitoring/cadvisor { };
 
   cassandra_2_1 = callPackage ../servers/nosql/cassandra/2.1.nix {
