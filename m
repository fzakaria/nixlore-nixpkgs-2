From: "Calvin Beck" <hobbes@ualberta.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httm: init at 0.17.5
Date: Sat, 19 Nov 2022 17:25:50 +0000
Message-ID: <201942.patch.978293c2b920@nixpkgs.nixlore.dev>
In-Reply-To: <201942@nixpkgs.nixlore.dev>
References: <201942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201942/commits/978293c2b92033289c86b63476e58d20742335df
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  6 ++++++
 pkgs/tools/misc/httm/default.nix | 31 +++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/httm/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33d6bcd382f3..5a4d5727fa22 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2182,6 +2182,12 @@
     githubId = 7435854;
     name = "Victor Calvert";
   };
+  CalvinBeck = {
+    email = "hobbes@ualberta.ca";
+    github = "Chobbes";
+    githubId = 5215874;
+    name = "Calvin Beck";
+  };
   cameronfyfe = {
     email = "cameron.j.fyfe@gmail.com";
     github = "cameronfyfe";
diff --git a/pkgs/tools/misc/httm/default.nix b/pkgs/tools/misc/httm/default.nix
new file mode 100644
index 000000000000..c7a38ba5237d
--- /dev/null
+++ b/pkgs/tools/misc/httm/default.nix
@@ -0,0 +1,31 @@
+{stdenv, lib, fetchFromGitHub, rustPlatform}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "httm";
+  version = "0.17.5";
+
+  src = fetchFromGitHub {
+    owner = "kimono-koans";
+    repo = pname;
+    # Fix 0.17.5 branch, unfortunately tag upstream is wrong.
+    rev = "b9870590bac18178ad2b16b99f3ac6be21dbb2c6";
+    sha256 = "sha256-XkIpEqZzPrP4g2Nbk5TN9qaJoamg7LE2NLgYjx1ys2w=";
+  };
+
+  cargoSha256 = "sha256-S/Uc23HmM76kUVBpg3seDIUPo0lPcaP3BPB8u6tsEOM=";
+
+  postInstall =
+''
+install -dm 755 "$out/share/man/man1"
+gzip -c ./httm.1 > "$out/share/man/man1/httm.1.gz"
+install -m 555 ./scripts/ounce.bash "$out/bin/ounce"
+install -m 555 ./scripts/bowie.bash "$out/bin/bowie"
+'';
+
+  meta = with lib; {
+    description = "Interactive, file-level Time Machine-like tool for ZFS/btrfs";
+    homepage = "https://github.com/kimono-koans/httm";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.CalvinBeck ];
+  };
+}
