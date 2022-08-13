From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix or-tools with absl::string_view
Date: Sat, 13 Aug 2022 20:04:31 +0000
Message-ID: <186490.patch.d5395c40c997@nixpkgs.nixlore.dev>
In-Reply-To: <186490@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490/commits/d5395c40c99724a5ce2eea96c77980ba9f5348e0
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../math/or-tools/absl-string_view.patch      | 19 +++++++++++++++++++
 .../science/math/or-tools/default.nix         |  4 ++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/or-tools/absl-string_view.patch

diff --git a/pkgs/development/libraries/science/math/or-tools/absl-string_view.patch b/pkgs/development/libraries/science/math/or-tools/absl-string_view.patch
new file mode 100644
index 000000000000..bb05e037f653
--- /dev/null
+++ b/pkgs/development/libraries/science/math/or-tools/absl-string_view.patch
@@ -0,0 +1,19 @@
+commit 32513329e4d024afaf0f62831587fa89c7990ea7
+Author: Tobias Mayer <tobim@fastmail.fm>
+Date:   Sun Aug 14 23:17:35 2022 +0200
+
+    Fix build with absl::string_view
+
+diff --git a/examples/cpp/network_routing_sat.cc b/examples/cpp/network_routing_sat.cc
+index b64fe87932..68bb84eb0a 100644
+--- a/examples/cpp/network_routing_sat.cc
++++ b/examples/cpp/network_routing_sat.cc
+@@ -131,7 +131,7 @@ class NetworkRoutingData {
+   void AddDemand(int source, int destination, int traffic) {
+     all_demands_[std::make_pair(source, destination)] = traffic;
+   }
+-  void set_name(absl::string_view name) { name_ = name; }
++  void set_name(absl::string_view name) { name_ = std::string{name}; }
+   void set_max_capacity(int max_capacity) { max_capacity_ = max_capacity; }
+   void set_fixed_charge_cost(int cost) { fixed_charge_cost_ = cost; }
+ 
diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
index 20978e31cff1..55f33cd70b0f 100644
--- a/pkgs/development/libraries/science/math/or-tools/default.nix
+++ b/pkgs/development/libraries/science/math/or-tools/default.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-dEYMPWpa3J9EqtCq3kubdUYJivNRTOKUpNDx3UC1IcQ=";
   };
 
+  patches = [
+    ./absl-string_view.patch
+  ];
+
   # The original build system uses cmake which does things like pull
   # in dependencies through git and Makefile creation time. We
   # obviously don't want to do this so instead we provide the
