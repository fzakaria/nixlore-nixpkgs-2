From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livekit-cli: init at 1.1.1
Date: Fri, 30 Sep 2022 16:11:21 +0000
Message-ID: <193736.patch.b3c2f45da0a3@nixpkgs.nixlore.dev>
In-Reply-To: <193736@nixpkgs.nixlore.dev>
References: <193736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193736/commits/b3c2f45da0a32dc2ac68137c9427a3df1a5b60c7
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/livekit/cli.nix    | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/servers/livekit/cli.nix

diff --git a/pkgs/servers/livekit/cli.nix b/pkgs/servers/livekit/cli.nix
new file mode 100644
index 000000000000..f840ddfca82a
--- /dev/null
+++ b/pkgs/servers/livekit/cli.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "livekit-cli";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "livekit";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-euA+MDCqUTAJ4X9D+XQWAs8HKnWOh+KclTdpoQHGADk=";
+  };
+
+  vendorSha256 = "sha256-HZJN4ZjVkk4NDb4/E6BPsgty8oKt7A3eTmJ/qUIaUAY=";
+
+  subPackages = [ "cmd/livekit-cli" ];
+
+  meta = with lib; {
+    description = "Command line interface to LiveKit";
+    homepage = "https://github.com/livekit/livekit-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f35f23d88cbb..126ef29a0ba6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23231,6 +23231,8 @@ with pkgs;
 
   livekit = callPackage ../servers/livekit { };
 
+  livekit-cli = callPackage ../servers/livekit/cli.nix { };
+
   livepeer = callPackage ../servers/livepeer { };
 
   lwan = callPackage ../servers/http/lwan { };
