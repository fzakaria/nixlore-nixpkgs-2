From: "Manoj Karthick" <manojkarthick@ymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expenses: init at 0.2.1
Date: Fri, 08 Jan 2021 08:29:45 +0000
Message-ID: <108753.patch.1c2823207668@nixpkgs.nixlore.dev>
In-Reply-To: <108753@nixpkgs.nixlore.dev>
References: <108753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108753/commits/1c28232076683c1edc8838a247ec448b6d421d18
X-GitHub-Login: manojkarthick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: An interactive command line expense logger
---
 pkgs/applications/misc/expenses/default.nix | 34 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/expenses/default.nix

diff --git a/pkgs/applications/misc/expenses/default.nix b/pkgs/applications/misc/expenses/default.nix
new file mode 100644
index 000000000000..6b118e541221
--- /dev/null
+++ b/pkgs/applications/misc/expenses/default.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, buildGoModule
+, fetchFromGitHub
+, sqlite
+}:
+
+buildGoModule rec {
+  pname = "expenses";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "manojkarthick";
+    repo = "expenses";
+    rev = "v${version}";
+    sha256 = "11wxaqbnrrg0rykx5905chi6rhmai1nqggdbhh6hiappr5rksl0j";
+  };
+
+  vendorSha256 = "1kwj63wl4kb16zl3lmi9bzj1az7vi453asdy52na0mjx4ymmjyk1";
+
+  # package does not contain any tests as of v0.2.1
+  doCheck = false;
+
+  buildInputs = [ sqlite ];
+
+  buildFlagsArray = [
+    "-ldflags=-s -w -X github.com/manojkarthick/expenses/cmd.Version=${version}"
+  ];
+
+  meta = with stdenv.lib; {
+   description = "An interactive command line expense logger";
+   license = licenses.mit;
+   maintainers = [ maintainers.manojkarthick ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd36c1a58759..b48eef9073f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21438,6 +21438,8 @@ in
 
   exercism = callPackage ../applications/misc/exercism { };
 
+  expenses = callPackage ../applications/misc/expenses { };
+
   go-libp2p-daemon = callPackage ../servers/go-libp2p-daemon { };
 
   go-motion = callPackage ../development/tools/go-motion { };
