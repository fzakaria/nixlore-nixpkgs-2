From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nerd-dictation: init at unstable-2023-04-19
Date: Thu, 04 Aug 2022 18:36:23 +0000
Message-ID: <185148.patch.9367ac0d4ed8@nixpkgs.nixlore.dev>
In-Reply-To: <185148@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148/commits/9367ac0d4ed8305ec2cb8f0d8ec26181438f3036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Reuben Steenekamp <reuben.steenekamp@gmail.com>
---
 .../accessibility/nerd-dictation/default.nix  | 56 +++++++++++++++++++
 .../nerd-dictation/fix-paths.patch            | 31 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 89 insertions(+)
 create mode 100644 pkgs/applications/accessibility/nerd-dictation/default.nix
 create mode 100644 pkgs/applications/accessibility/nerd-dictation/fix-paths.patch

diff --git a/pkgs/applications/accessibility/nerd-dictation/default.nix b/pkgs/applications/accessibility/nerd-dictation/default.nix
new file mode 100644
index 000000000000..dc708a21d3bf
--- /dev/null
+++ b/pkgs/applications/accessibility/nerd-dictation/default.nix
@@ -0,0 +1,56 @@
+{ fetchFromGitHub
+, substituteAll
+, lib
+, stdenv
+, python3
+, pulseaudio
+, xdotool
+, ydotool
+, unstableGitUpdater
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "nerd-dictation";
+  version = "unstable-2023-04-19";
+
+  src = fetchFromGitHub {
+    owner = "ideasman42";
+    repo = "nerd-dictation";
+    rev = "96ef5ce64d37c7ebe9a704315665096ac4a697d4";
+    hash = "sha256-w8EG6x0ieb9PwetNHkRHDE1FjVEH7QvjxPasaQwOAkg=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      parec = "${pulseaudio}/bin/parec";
+      xdotool = "${xdotool}/bin/xdotool";
+      ydotool = "${ydotool}/bin/ydotool";
+    })
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    vosk-python
+  ];
+
+  postPatch = ''
+    cd package/python
+  '';
+
+  # No tests.
+  doCheck = false;
+
+  # Broken for some reason.
+  dontUsePythonCatchConflicts = true;
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = with lib; {
+    description = "Simple, hackable offline speech to text";
+    homepage = "https://github.com/ideasman42/nerd-dictation";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/applications/accessibility/nerd-dictation/fix-paths.patch b/pkgs/applications/accessibility/nerd-dictation/fix-paths.patch
new file mode 100644
index 000000000000..a0c5088d617d
--- /dev/null
+++ b/pkgs/applications/accessibility/nerd-dictation/fix-paths.patch
@@ -0,0 +1,31 @@
+diff --git a/nerd-dictation b/nerd-dictation
+index 9f4d1ad..f972c4f 100755
+--- a/nerd-dictation
++++ b/nerd-dictation
+@@ -138,7 +138,7 @@ def execfile(filepath: str, mod: Optional[ModuleType] = None) -> Optional[Module
+ # Simulate Input: XDOTOOL
+ #
+ def simulate_typing_with_xdotool(delete_prev_chars: int, text: str) -> None:
+-    cmd = "xdotool"
++    cmd = "@xdotool@"
+ 
+     # No setup/tear-down.
+     if delete_prev_chars == SIMULATE_INPUT_CODE_COMMAND:
+@@ -169,7 +169,7 @@ def simulate_typing_with_xdotool(delete_prev_chars: int, text: str) -> None:
+ # Simulate Input: YDOTOOL
+ #
+ def simulate_typing_with_ydotool(delete_prev_chars: int, text: str) -> None:
+-    cmd = "ydotool"
++    cmd = "@ydotool@"
+ 
+     # No setup/tear-down.
+     if delete_prev_chars == SIMULATE_INPUT_CODE_COMMAND:
+@@ -873,7 +873,7 @@ def recording_proc_with_non_blocking_stdout(
+ ) -> "Tuple[subprocess.Popen[bytes], IO[bytes]]":
+     if input_method == "PAREC":
+         cmd = (
+-            "parec",
++            "@parec@",
+             "--record",
+             "--rate=%d" % sample_rate,
+             "--channels=1",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e208c2fff8a9..c38d0c3e62cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10365,6 +10365,8 @@ with pkgs;
 
   nerdfonts = callPackage ../data/fonts/nerdfonts { };
 
+  nerd-dictation = callPackage ../applications/accessibility/nerd-dictation { };
+
   netatalk = callPackage ../tools/filesystems/netatalk { };
 
   netavark = callPackage ../tools/networking/netavark { };
