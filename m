From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixosTests.vscodium: add comments
Date: Wed, 19 May 2021 12:35:27 +0000
Message-ID: <123680.patch.6b9977942adb@nixpkgs.nixlore.dev>
In-Reply-To: <123680@nixpkgs.nixlore.dev>
References: <123680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123680/commits/6b9977942adb40518d74eead610d5e92b7067863
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vscodium.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index a572181b88e6..43a0d61c856f 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -39,24 +39,29 @@ let
         machine.wait_for_unit('graphical.target')
         machine.wait_until_succeeds('pgrep -x codium')
 
+        # Wait until vscodium is visible. "File" is in the menu bar.
         machine.wait_for_text('File')
         machine.screenshot('start_screen')
 
         test_string = 'testfile'
 
+        # Create a new file
         machine.send_key('ctrl-n')
         machine.wait_for_text('Untitled')
         machine.screenshot('empty_editor')
 
+        # Type a string
         machine.send_chars(test_string)
         machine.wait_for_text(test_string)
         machine.screenshot('editor')
 
+        # Save the file
         machine.send_key('ctrl-s')
         machine.wait_for_text('Save')
         machine.screenshot('save_window')
-
         machine.send_key('ret')
+
+        # (the default filename is the first line of the file)
         machine.wait_for_file(f'/home/alice/{test_string}')
       '';
     });
