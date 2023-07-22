From: "Gustavo Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass-sxatm: init at 0.1.0
Date: Sat, 22 Jul 2023 19:58:15 +0000
Message-ID: <244891.patch.5f655dd7c665@nixpkgs.nixlore.dev>
In-Reply-To: <244891@nixpkgs.nixlore.dev>
References: <244891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244891/commits/5f655dd7c6655dbaefcb5c07d72ee48dad36ac9b
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/pass/extensions/default.nix      |  1 +
 pkgs/tools/security/pass/extensions/sxatm.nix | 67 +++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/tools/security/pass/extensions/sxatm.nix

diff --git a/pkgs/tools/security/pass/extensions/default.nix b/pkgs/tools/security/pass/extensions/default.nix
index 96c252156de8..334f7d4681d4 100644
--- a/pkgs/tools/security/pass/extensions/default.nix
+++ b/pkgs/tools/security/pass/extensions/default.nix
@@ -9,6 +9,7 @@ with pkgs;
   pass-checkup = callPackage ./checkup.nix {};
   pass-import = callPackage ./import.nix {};
   pass-otp = callPackage ./otp.nix {};
+  pass-sxatm = callPackage ./sxatm.nix {};
   pass-tomb = callPackage ./tomb.nix {};
   pass-update = callPackage ./update.nix {};
   pass-genphrase = callPackage ./genphrase.nix {};
diff --git a/pkgs/tools/security/pass/extensions/sxatm.nix b/pkgs/tools/security/pass/extensions/sxatm.nix
new file mode 100644
index 000000000000..39e0c8d5cbad
--- /dev/null
+++ b/pkgs/tools/security/pass/extensions/sxatm.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenvNoCC
+, fetchFromSourcehut
+, shellcheck
+, shellspec
+, gnupg
+, pass
+, shfmt
+, scdoc
+, dmenu
+, libnotify
+, xdotool
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "pass-sxatm";
+  version = "0.1.0";
+  src = fetchFromSourcehut {
+    owner = "~onemoresuza";
+    repo = pname;
+    rev = version;
+    domain = "sr.ht";
+    vc = "git";
+    hash = "sha256-+3jbB4zvgsLJybfcYZAqpY4WEyqcG09ixWf3kX447u4=";
+  };
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  nativeCheckInputs = [
+    shellcheck
+    shellspec
+    gnupg
+    pass
+  ];
+
+  nativeBuildInputs = [
+    shfmt
+    scdoc
+  ];
+
+  patchPhase = with lib; ''
+    sed -i \
+      's#\(PASSWORD_STORE_SXATM_MENU:-\)"dmenu"#\1"${getExe dmenu}"#' \
+      "sxatm.bash"
+
+    sed -i \
+      's#\(PASSWORD_STORE_SXATM_NOTIFIER:-\)"notify-send"#\1"${getExe libnotify}"#' \
+      "sxatm.bash"
+
+    sed -i \
+      's#xdotool#${getBin xdotool}/bin/xdotool #g' \
+      "sxatm.bash"
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A simple X autofill tool with menu for pass";
+    homepage = "https://sr.ht/~onemoresuza/pass-sxatm/";
+    downloadPage = "https://git.sr.ht/~onemoresuza/pass-sxatm/refs/${version}";
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ onemoresuza ];
+  };
+}
