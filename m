From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] livekit: init at 1.2.3
Date: Fri, 30 Sep 2022 16:11:20 +0000
Message-ID: <193736.patch.df2e3c13590c@nixpkgs.nixlore.dev>
In-Reply-To: <193736@nixpkgs.nixlore.dev>
References: <193736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193736/commits/df2e3c13590ccc7e79a29f787a0af5778e642315
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/livekit/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/livekit/default.nix

diff --git a/pkgs/servers/livekit/default.nix b/pkgs/servers/livekit/default.nix
new file mode 100644
index 000000000000..8302d4933564
--- /dev/null
+++ b/pkgs/servers/livekit/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+buildGoModule rec {
+  pname = "livekit";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "livekit";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-O+nmPbh5msecYrMcXGzh+JmNXKjHt+M66yMYZ7LRDjc=";
+  };
+
+  vendorSha256 = "sha256-V2svyh/QegO6/03cq8iWBxNMYtt+imFUrTwgLtB19uw=";
+
+  subPackages = [ "cmd/server" ];
+
+  postInstall = ''
+    mv "$out/bin/server" "$out/bin/livekit"
+  '';
+
+  meta = with lib; {
+    description = "Scalable, high-performance WebRTC SFU";
+    homepage = "https://github.com/livekit/livekit";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d58ecb7625b5..f35f23d88cbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23229,6 +23229,8 @@ with pkgs;
 
   listmonk = callPackage ../servers/mail/listmonk { };
 
+  livekit = callPackage ../servers/livekit { };
+
   livepeer = callPackage ../servers/livepeer { };
 
   lwan = callPackage ../servers/http/lwan { };
