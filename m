From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixosTests.pulseAudio: record output
Date: Fri, 07 Jan 2022 23:21:27 +0000
Message-ID: <153916.patch.ed6720b1028b@nixpkgs.nixlore.dev>
In-Reply-To: <153916@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916/commits/ed6720b1028bc5f2cd76a252f8f93c59add01a2f
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pulseaudio.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index 4e2ce679acd7..bc78d007fcbd 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -36,7 +36,7 @@ let
               support32Bit = true;
               inherit systemWide;
             };
-
+            virtualisation.audio = true;
             environment.systemPackages = [ testers.testPlay pkgs.pavucontrol ]
               ++ lib.optional pkgs.stdenv.isx86_64 testers.testPlay32;
           } // lib.optionalAttrs systemWide {
@@ -47,16 +47,22 @@ let
         enableOCR = true;
 
         testScript = { ... }: ''
+          import platform
+
+          tests = ['testPlay']
+          if platform.machine() == "x86_64":
+              tests.append('testPlay32')
+
           machine.wait_until_succeeds("pgrep xterm")
           machine.wait_for_text("alice@machine")
 
-          machine.send_chars("testPlay \n")
-          machine.wait_for_file("/tmp/testPlay_success")
-          ${lib.optionalString pkgs.stdenv.isx86_64 ''
-            machine.send_chars("testPlay32 \n")
-            machine.wait_for_file("/tmp/testPlay32_success")
-          ''}
-          machine.screenshot("testPlay")
+          for test in tests:
+              machine.send_chars(test)
+              with machine.record_audio(test):
+                  machine.send_key("ret")
+                  machine.wait_for_file(f"/tmp/{test}_success")
+              machine.screenshot(test)
+              machine.send_key("ctrl-l")
 
           # Pavucontrol only loads when Pulseaudio is running. If it isn't, the
           # text "Playback" (one of the tabs) will never show.
