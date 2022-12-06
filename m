From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imaginary: init at 1.2.4
Date: Tue, 06 Dec 2022 15:30:58 +0000
Message-ID: <204802.patch.7327af62e7bb@nixpkgs.nixlore.dev>
In-Reply-To: <204802@nixpkgs.nixlore.dev>
References: <204802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204802/commits/7327af62e7bb73e161b1ffc9836d6329073f2009
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/imaginary/default.nix | 38 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/servers/imaginary/default.nix

diff --git a/pkgs/servers/imaginary/default.nix b/pkgs/servers/imaginary/default.nix
new file mode 100644
index 000000000000..ec8eff3e84b6
--- /dev/null
+++ b/pkgs/servers/imaginary/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, vips
+}:
+
+buildGoModule rec {
+  pname = "imaginary";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "h2non";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-oEkFoZMaNNJPMisqpIneeLK/sA23gaTWJ4nqtDHkrwA=";
+  };
+
+  vendorSha256 = "sha256-BluY6Fz4yAKJ/A9aFuPPsgQN9N/5yd8g8rDfIZeYz5U=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ vips ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-h"
+    "-X main.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Fast, simple, scalable, Docker-ready HTTP microservice for high-level image processing";
+    homepage = "https://github.com/h2non/imaginary";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7a1949c7b5f..f0a78bbd7d6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29669,6 +29669,8 @@ with pkgs;
     ghostscriptSupport = true;
   });
 
+  imaginary = callPackage ../servers/imaginary { };
+
   imagination = callPackage ../applications/video/imagination { };
 
   inherit (nodePackages) imapnotify;
