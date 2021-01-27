From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.simpervisor: init at 0.4
Date: Wed, 27 Jan 2021 02:00:40 +0000
Message-ID: <110907.patch.841f0fa1c4ae@nixpkgs.nixlore.dev>
In-Reply-To: <110907@nixpkgs.nixlore.dev>
References: <110907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110907/commits/841f0fa1c4aecf20d16633a7f22e3c55f4f76f7e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simpervisor/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/simpervisor/default.nix

diff --git a/pkgs/development/python-modules/simpervisor/default.nix b/pkgs/development/python-modules/simpervisor/default.nix
new file mode 100644
index 000000000000..6a49ec5da930
--- /dev/null
+++ b/pkgs/development/python-modules/simpervisor/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytest
+, pytest-asyncio
+, aiohttp
+}:
+
+buildPythonPackage rec {
+  pname = "simpervisor";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "yuvipanda";
+    repo = "simpervisor";
+    rev = "v${version}";
+    sha256 = "1brsisx7saf4ic0dih1n5y7rbdbwn1ywv9pl32bch3061r46prvv";
+  };
+
+  checkInputs = [
+    pytest
+    pytest-asyncio
+    aiohttp
+  ];
+
+  checkPhase = ''
+    pytest --ignore tests/test_ready.py
+  '';
+
+  meta = with lib; {
+    description = "Simple async process supervisor";
+    homepage = https://github.com/yuvipanda/simpervisor;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13ef9ec9b00a..326b4460ec12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7099,6 +7099,8 @@ in {
 
   simanneal = callPackage ../development/python-modules/simanneal { };
 
+  simpervisor = callPackage ../development/python-modules/simpervisor { };
+
   simpleai = callPackage ../development/python-modules/simpleai { };
 
   simpleaudio = callPackage ../development/python-modules/simpleaudio { };
