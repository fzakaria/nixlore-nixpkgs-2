From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: init at 1.15.1
Date: Mon, 31 Jul 2023 06:24:07 +0000
Message-ID: <246307.patch.62dae1e35264@nixpkgs.nixlore.dev>
In-Reply-To: <246307@nixpkgs.nixlore.dev>
References: <246307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246307/commits/62dae1e352640cc9f96aa647dbbdb3465fa74903
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/icloudpd/default.nix           | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/applications/networking/icloudpd/default.nix

diff --git a/pkgs/applications/networking/icloudpd/default.nix b/pkgs/applications/networking/icloudpd/default.nix
new file mode 100644
index 000000000000..c851ed37b2ff
--- /dev/null
+++ b/pkgs/applications/networking/icloudpd/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3Packages
+, nix-update-script
+, icloudpd
+, testers
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "icloudpd";
+  version = "1.15.1";
+  format = "pyproject";
+
+  src =  fetchFromGitHub {
+    owner = "icloud-photos-downloader";
+    repo = "icloud_photos_downloader";
+    rev = "v${version}";
+    sha256 = "sha256-nKtV9VGcEiIVfg1XeHzIw9kr2pp4aHugfjVK03iPDR8=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    wheel
+    setuptools
+    requests
+    schema
+    click
+    python-dateutil
+    tqdm
+    piexif
+    urllib3
+    six
+    tzlocal
+    pytz
+    certifi
+    future
+    keyring
+    keyrings-alt
+    pytest
+    mock
+    freezegun
+    vcrpy
+    pytest-cov
+    pylint
+    coveralls
+    autopep8
+    pytest-timeout
+    pytest-xdist
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = testers.testVersion { package = icloudpd; };
+  };
+
+  preBuild = ''
+    substituteInPlace pyproject.toml \
+      --replace "certifi>=2022.12.7,<2023" "certifi" \
+      --replace "urllib3>=1.26.14,<2" "urllib3" \
+      --replace "pytz>=2022.7.1,<2023" "pytz"
+  '';
+  doCheck = false;
+  meta = with lib; {
+    homepage = "https://github.com/icloud-photos-downloader/icloud_photos_downloader";
+    description = "iCloud Photos Downloader";
+    license = licenses.mit;
+    maintainers = with maintainers; [ anpin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c17c195aa1e1..fe5a35d7ab9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41793,4 +41793,6 @@ with pkgs;
   gitrs = callPackage ../tools/misc/gitrs { };
 
   wttrbar = callPackage ../applications/misc/wttrbar { };
+
+  icloudpd = callPackage ../applications/networking/icloudpd { };
 }
