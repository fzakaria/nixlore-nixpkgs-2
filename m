From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: init at 1.7.2
Date: Sat, 07 May 2022 22:00:50 +0000
Message-ID: <171998.patch.9e09f9e35b9a@nixpkgs.nixlore.dev>
In-Reply-To: <171998@nixpkgs.nixlore.dev>
References: <171998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171998/commits/9e09f9e35b9af5821d3baad16dfe6cf9db753f31
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/icloudpd/default.nix | 79 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/misc/icloudpd/default.nix

diff --git a/pkgs/applications/misc/icloudpd/default.nix b/pkgs/applications/misc/icloudpd/default.nix
new file mode 100644
index 000000000000..bec94d0cf399
--- /dev/null
+++ b/pkgs/applications/misc/icloudpd/default.nix
@@ -0,0 +1,79 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, click
+, piexif
+, pyicloud
+, python-dateutil
+, requests
+, schema
+, tqdm
+, pytestCheckHook
+, vcrpy
+, mock
+, freezegun
+}:
+
+buildPythonApplication rec {
+  pname = "icloudpd";
+  version = "1.7.2";
+
+  src = fetchFromGitHub {
+    owner = "icloud-photos-downloader";
+    repo = "icloud_photos_downloader";
+    rev = "v${version}";
+    sha256 = "aRF8M3w39CNjEvFGX3PgKQq3PxLUCLcVz+H/Q/t0YKk=";
+  };
+
+  propagatedBuildInputs = [
+    click
+    piexif
+    pyicloud
+    python-dateutil
+    requests
+    schema
+    tqdm
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    vcrpy
+    mock
+    freezegun
+  ];
+
+  postPatch = ''
+    # Unpin dependencies.
+    # Also unfork pyicloud https://github.com/icloud-photos-downloader/icloud_photos_downloader/issues/179
+    substituteInPlace requirements.txt \
+      --replace 'pyicloud_ipd==' 'pyicloud>=' \
+      --replace 'click==' 'click>=' \
+      --replace 'python_dateutil==' 'python_dateutil>=' \
+      --replace 'schema==' 'schema>=' \
+      --replace 'tqdm==' 'tqdm>='
+
+    # Use non-forked version.
+    sed -i 's/pyicloud_ipd/pyicloud/g' $(grep -lr pyicloud_ipd)
+
+    # Update API to classes renamed in 0.9.4
+    # https://github.com/picklepete/pyicloud/releases/tag/0.9.4
+    sed -i 's/PyiCloudAPIResponseError/PyiCloudAPIResponseException/g' $(grep -lr PyiCloudAPIResponseError)
+    sed -i 's/NoStoredPasswordAvailable/PyiCloudNoStoredPasswordAvailableException/g' $(grep -lr NoStoredPasswordAvailable)
+  '';
+
+  preCheck = ''
+    # Tests try to create ~/.pyicloud
+    export HOME="$(mktemp -d)"
+  '';
+
+  # Too broken.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Command-line tool to download photos and videos from iCloud";
+    homepage = "https://github.com/icloud-photos-downloader/icloud_photos_downloader";
+    changelog = "https://github.com/icloud-photos-downloader/icloud_photos_downloader/raw/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae0c1c4f8033..082afdf241cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7032,6 +7032,8 @@ with pkgs;
 
   deco = callPackage ../applications/misc/deco { };
 
+  icloudpd = python3Packages.callPackage ../applications/misc/icloudpd { };
+
   icoutils = callPackage ../tools/graphics/icoutils { };
 
   idutils = callPackage ../tools/misc/idutils { };
