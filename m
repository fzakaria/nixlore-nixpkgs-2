From: "Nate Gay" <email@n8.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nesthub: init at 1.2.0
Date: Sun, 19 Sep 2021 23:46:34 +0000
Message-ID: <138592.patch.1ddce35e1adb@nixpkgs.nixlore.dev>
In-Reply-To: <138592@nixpkgs.nixlore.dev>
References: <138592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138592/commits/1ddce35e1adbb21799deafbe719bc1564228966d
X-GitHub-Login: nateinaction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/nesthub/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/servers/misc/nesthub/default.nix

diff --git a/pkgs/servers/misc/nesthub/default.nix b/pkgs/servers/misc/nesthub/default.nix
new file mode 100644
index 000000000000..c3f53dda0a60
--- /dev/null
+++ b/pkgs/servers/misc/nesthub/default.nix
@@ -0,0 +1,23 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "nesthub";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "yangl1996";
+    repo = "nesthub";
+    rev = "v${version}";
+    sha256 = "013zk8r0zadwh40wdmagzgvsvbpj6yya31gg3fx2iw28slh40vrh";
+  };
+
+  vendorSha256 = "1hm97iyj7cwh7vckj3sv0q93wp1bxjj24bjkrzpphgas7v559dj9";
+
+  meta = with lib; {
+    description = "HomeKit bridge for Nest thermostats";
+    homepage = "https://github.com/yangl1996/nesthub";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nateinaction ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b151eff3380..2c1845be789b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3187,6 +3187,8 @@ with pkgs;
 
   n2n = callPackage ../tools/networking/n2n { };
 
+  nesthub = callPackage ../servers/misc/nesthub { };
+
   nextdns = callPackage ../applications/networking/nextdns { };
 
   ngadmin = callPackage ../applications/networking/ngadmin { };
