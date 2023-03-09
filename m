From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydrasect: init at unstable-2022-05-30
Date: Thu, 09 Mar 2023 20:02:03 +0000
Message-ID: <220380.patch.2ecef96bf4d8@nixpkgs.nixlore.dev>
In-Reply-To: <220380@nixpkgs.nixlore.dev>
References: <220380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220380/commits/2ecef96bf4d869fd91154d7beba1c3afcbff572e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrasect/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydrasect/package.nix

diff --git a/pkgs/by-name/hy/hydrasect/package.nix b/pkgs/by-name/hy/hydrasect/package.nix
new file mode 100644
index 000000000000..081557ca3af4
--- /dev/null
+++ b/pkgs/by-name/hy/hydrasect/package.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, lib
+, fetchgit
+, meson
+, ninja
+, rustc
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation {
+  pname = "hydrasect";
+  version = "unstable-2022-05-30";
+
+  src = fetchgit {
+    url = "https://git.qyliss.net/hydrasect.git";
+    rev = "e8ac7c351122f1a8fc3dbf0cd4805cf2e83d14da";
+    hash = "sha256-A1FJGaFGm4Dw28gscOa5fY8Zumjg/0lUe0wul7bmpmw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    rustc
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "Bisect nix builds";
+    homepage = "https://git.qyliss.net/hydrasect/about/";
+    license = licenses.eupl12;
+    maintainers = with maintainers; [ ];
+  };
+}
