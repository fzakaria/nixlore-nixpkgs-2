From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer.luksroot test failing on master (sometimes)
Date: Sun, 31 Jan 2021 17:33:56 +0000
Message-ID: <111223.c770418629@nixpkgs.nixlore.dev>
In-Reply-To: <111223@nixpkgs.nixlore.dev>
References: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223#issuecomment-770418629
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@szlend No, that did not help:
```diff
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -373,6 +373,7 @@ let
       preBootCommands = ''
         machine.start()
         machine.wait_for_text("Passphrase for")
+        machine.sleep(1)
         machine.send_chars("supersecret\n")
       '';
     };
```
```
boot-after-install # [    0.924911] cdrom: Uniform CD-ROM driver Revision: 3.20
(2.39 seconds)
boot-after-install: performing optical character recognition
boot-after-install: sending monitor command: screendump /build/tmp7s_m5i7m
(3.57 seconds)
(12.50 seconds)
boot-after-install: must succeed: sleep 1
boot-after-install: waiting for the VM to finish booting
```
(hangs forever)

Edit: Of course that doesn’t work, since `machine.sleep` needs a shell first. But `time.sleep` doesn’t work either:
```diff
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -371,8 +371,11 @@ let
       '';
       enableOCR = true;
       preBootCommands = ''
+        import time
+
         machine.start()
         machine.wait_for_text("Passphrase for")
+        time.sleep(1)
         machine.send_chars("supersecret\n")
       '';
     };
```
```
boot-after-install # [    0.938536] cdrom: Uniform CD-ROM driver Revision: 3.20
(2.44 seconds)
boot-after-install: performing optical character recognition
boot-after-install: sending monitor command: screendump /build/tmpoiqwhv4p
(3.80 seconds)
(12.77 seconds)
boot-after-install: sending keys ‘supersecret
‘
boot-after-install: sending monitor command: sendkey s
boot-after-install: sending monitor command: sendkey u
boot-after-install: sending monitor command: sendkey p
boot-after-install: sending monitor command: sendkey e
boot-after-install: sending monitor command: sendkey r
boot-after-install: sending monitor command: sendkey s
boot-after-install: sending monitor command: sendkey e
boot-after-install: sending monitor command: sendkey c
boot-after-install: sending monitor command: sendkey r
boot-after-install: sending monitor command: sendkey e
boot-after-install: sending monitor command: sendkey t
boot-after-install: sending monitor command: sendkey ret
(0.00 seconds)
Assert that /boot get mounted
boot-after-install: waiting for the VM to finish booting
```
(hangs forever)
