From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] Revert whitespace changes
Date: Tue, 07 Dec 2021 04:25:12 +0000
Message-ID: <149241.patch.ea8a7c133b81@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/ea8a7c133b819a0a24ead0d8aab19a1f2d9f75b4
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 1102 ++++++++++++------------
 1 file changed, 542 insertions(+), 560 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index bbabd5d7bd22..24e053da11c3 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -141,347 +141,344 @@ let
   '';
 
   openCommand = name: dev: assert name == dev.name;
-    let
-      csopen = "cryptsetup luksOpen ${dev.device} ${dev.name}"
-        + optionalString dev.allowDiscards " --allow-discards"
-        + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
-        + optionalString (dev.header != null) " --header=${dev.header}";
-      cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
-    in
-    ''
-        # Wait for luksRoot (and optionally keyFile and/or header) to appear, e.g.
-        # if on a USB drive.
-        wait_target "device" ${dev.device} || die "${dev.device} is unavailable"
-
-        ${optionalString (dev.header != null) ''
-          wait_target "header" ${dev.header} || die "${dev.header} is unavailable"
-        ''}
+  let
+    csopen = "cryptsetup luksOpen ${dev.device} ${dev.name}"
+           + optionalString dev.allowDiscards " --allow-discards"
+           + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
+           + optionalString (dev.header != null) " --header=${dev.header}";
+    cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
+  in ''
+    # Wait for luksRoot (and optionally keyFile and/or header) to appear, e.g.
+    # if on a USB drive.
+    wait_target "device" ${dev.device} || die "${dev.device} is unavailable"
+
+    ${optionalString (dev.header != null) ''
+      wait_target "header" ${dev.header} || die "${dev.header} is unavailable"
+    ''}
 
-        do_open_passphrase() {
-            local passphrase
+    do_open_passphrase() {
+        local passphrase
 
+        while true; do
+            echo -n "Passphrase for ${dev.device}: "
+            passphrase=
             while true; do
-                echo -n "Passphrase for ${dev.device}: "
-                passphrase=
-                while true; do
-                    if [ -e /crypt-ramfs/passphrase ]; then
-                        echo "reused"
-                        passphrase=$(cat /crypt-ramfs/passphrase)
-                        break
-                    else
-                        # ask cryptsetup-askpass
-                        echo -n "${dev.device}" > /crypt-ramfs/device
-
-                        # and try reading it from /dev/console with a timeout
-                        IFS= read -t 1 -r passphrase
-                        if [ -n "$passphrase" ]; then
-                           ${if luks.reusePassphrases then ''
-                             # remember it for the next device
-                             echo -n "$passphrase" > /crypt-ramfs/passphrase
-                           '' else ''
-                             # Don't save it to ramfs. We are very paranoid
-                           ''}
-                           echo
-                           break
-                        fi
-                    fi
-                done
-                echo -n "Verifying passphrase for ${dev.device}..."
-                echo -n "$passphrase" | ${csopen} --key-file=-
-                if [ $? == 0 ]; then
-                    echo " - success"
-                    ${if luks.reusePassphrases then ''
-                      # we don't rm here because we might reuse it for the next device
-                    '' else ''
-                      rm -f /crypt-ramfs/passphrase
-                    ''}
+                if [ -e /crypt-ramfs/passphrase ]; then
+                    echo "reused"
+                    passphrase=$(cat /crypt-ramfs/passphrase)
                     break
                 else
-                    echo " - failure"
-                    # ask for a different one
-                    rm -f /crypt-ramfs/passphrase
+                    # ask cryptsetup-askpass
+                    echo -n "${dev.device}" > /crypt-ramfs/device
+
+                    # and try reading it from /dev/console with a timeout
+                    IFS= read -t 1 -r passphrase
+                    if [ -n "$passphrase" ]; then
+                       ${if luks.reusePassphrases then ''
+                         # remember it for the next device
+                         echo -n "$passphrase" > /crypt-ramfs/passphrase
+                       '' else ''
+                         # Don't save it to ramfs. We are very paranoid
+                       ''}
+                       echo
+                       break
+                    fi
                 fi
             done
-        }
-
-        # LUKS
-        open_normally() {
-            ${if (dev.keyFile != null) then ''
-            if wait_target "key file" ${dev.keyFile}; then
-                ${csopen} --key-file=${dev.keyFile} \
-                  ${optionalString (dev.keyFileSize != null) "--keyfile-size=${toString dev.keyFileSize}"} \
-                  ${optionalString (dev.keyFileOffset != null) "--keyfile-offset=${toString dev.keyFileOffset}"}
+            echo -n "Verifying passphrase for ${dev.device}..."
+            echo -n "$passphrase" | ${csopen} --key-file=-
+            if [ $? == 0 ]; then
+                echo " - success"
+                ${if luks.reusePassphrases then ''
+                  # we don't rm here because we might reuse it for the next device
+                '' else ''
+                  rm -f /crypt-ramfs/passphrase
+                ''}
+                break
             else
-                ${if dev.fallbackToPassword then "echo" else "die"} "${dev.keyFile} is unavailable"
-                echo " - failing back to interactive password prompt"
-                do_open_passphrase
+                echo " - failure"
+                # ask for a different one
+                rm -f /crypt-ramfs/passphrase
             fi
-            '' else ''
-            do_open_passphrase
-            ''}
-        }
-
-        ${optionalString (luks.yubikeySupport && (dev.yubikey != null)) ''
-        # YubiKey
-        rbtohex() {
-            ( od -An -vtx1 | tr -d ' \n' )
-        }
-
-        hextorb() {
-            ( tr '[:lower:]' '[:upper:]' | sed -e 's/\([0-9A-F]\{2\}\)/\\\\\\x\1/gI' | xargs printf )
-        }
+        done
+    }
 
-        do_open_yubikey() {
-            # Make all of these local to this function
-            # to prevent their values being leaked
-            local salt
-            local iterations
-            local k_user
-            local challenge
-            local response
-            local k_luks
-            local opened
-            local new_salt
-            local new_iterations
-            local new_challenge
-            local new_response
-            local new_k_luks
-
-            mount -t ${dev.yubikey.storage.fsType} ${dev.yubikey.storage.device} /crypt-storage || \
-              die "Failed to mount YubiKey salt storage device"
-
-            salt="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 1p | tr -d '\n')"
-            iterations="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 2p | tr -d '\n')"
-            challenge="$(echo -n $salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
-            response="$(ykchalresp -${toString dev.yubikey.slot} -x $challenge 2>/dev/null)"
-
-            for try in $(seq 3); do
-                ${optionalString dev.yubikey.twoFactor ''
-                echo -n "Enter two-factor passphrase: "
-                k_user=
-                while true; do
-                    if [ -e /crypt-ramfs/passphrase ]; then
-                        echo "reused"
-                        k_user=$(cat /crypt-ramfs/passphrase)
-                        break
-                    else
-                        # Try reading it from /dev/console with a timeout
-                        IFS= read -t 1 -r k_user
-                        if [ -n "$k_user" ]; then
-                           ${if luks.reusePassphrases then ''
-                             # Remember it for the next device
-                             echo -n "$k_user" > /crypt-ramfs/passphrase
-                           '' else ''
-                             # Don't save it to ramfs. We are very paranoid
-                           ''}
-                           echo
-                           break
-                        fi
-                    fi
-                done
-                ''}
+    # LUKS
+    open_normally() {
+        ${if (dev.keyFile != null) then ''
+        if wait_target "key file" ${dev.keyFile}; then
+            ${csopen} --key-file=${dev.keyFile} \
+              ${optionalString (dev.keyFileSize != null) "--keyfile-size=${toString dev.keyFileSize}"} \
+              ${optionalString (dev.keyFileOffset != null) "--keyfile-offset=${toString dev.keyFileOffset}"}
+        else
+            ${if dev.fallbackToPassword then "echo" else "die"} "${dev.keyFile} is unavailable"
+            echo " - failing back to interactive password prompt"
+            do_open_passphrase
+        fi
+        '' else ''
+        do_open_passphrase
+        ''}
+    }
 
-                if [ ! -z "$k_user" ]; then
-                    k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $iterations $response | rbtohex)"
-                else
-                    k_luks="$(echo | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $iterations $response | rbtohex)"
-                fi
+    ${optionalString (luks.yubikeySupport && (dev.yubikey != null)) ''
+    # YubiKey
+    rbtohex() {
+        ( od -An -vtx1 | tr -d ' \n' )
+    }
 
-                echo -n "$k_luks" | hextorb | ${csopen} --key-file=-
+    hextorb() {
+        ( tr '[:lower:]' '[:upper:]' | sed -e 's/\([0-9A-F]\{2\}\)/\\\\\\x\1/gI' | xargs printf )
+    }
 
-                if [ $? == 0 ]; then
-                    opened=true
-                    ${if luks.reusePassphrases then ''
-                      # We don't rm here because we might reuse it for the next device
-                    '' else ''
-                      rm -f /crypt-ramfs/passphrase
-                    ''}
+    do_open_yubikey() {
+        # Make all of these local to this function
+        # to prevent their values being leaked
+        local salt
+        local iterations
+        local k_user
+        local challenge
+        local response
+        local k_luks
+        local opened
+        local new_salt
+        local new_iterations
+        local new_challenge
+        local new_response
+        local new_k_luks
+
+        mount -t ${dev.yubikey.storage.fsType} ${dev.yubikey.storage.device} /crypt-storage || \
+          die "Failed to mount YubiKey salt storage device"
+
+        salt="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 1p | tr -d '\n')"
+        iterations="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 2p | tr -d '\n')"
+        challenge="$(echo -n $salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
+        response="$(ykchalresp -${toString dev.yubikey.slot} -x $challenge 2>/dev/null)"
+
+        for try in $(seq 3); do
+            ${optionalString dev.yubikey.twoFactor ''
+            echo -n "Enter two-factor passphrase: "
+            k_user=
+            while true; do
+                if [ -e /crypt-ramfs/passphrase ]; then
+                    echo "reused"
+                    k_user=$(cat /crypt-ramfs/passphrase)
                     break
                 else
-                    opened=false
-                    echo "Authentication failed!"
+                    # Try reading it from /dev/console with a timeout
+                    IFS= read -t 1 -r k_user
+                    if [ -n "$k_user" ]; then
+                       ${if luks.reusePassphrases then ''
+                         # Remember it for the next device
+                         echo -n "$k_user" > /crypt-ramfs/passphrase
+                       '' else ''
+                         # Don't save it to ramfs. We are very paranoid
+                       ''}
+                       echo
+                       break
+                    fi
                 fi
             done
-
-            [ "$opened" == false ] && die "Maximum authentication errors reached"
-
-            echo -n "Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)..."
-            for i in $(seq ${toString dev.yubikey.saltLength}); do
-                byte="$(dd if=/dev/random bs=1 count=1 2>/dev/null | rbtohex)";
-                new_salt="$new_salt$byte";
-                echo -n .
-            done;
-            echo "ok"
-
-            new_iterations="$iterations"
-            ${optionalString (dev.yubikey.iterationStep > 0) ''
-            new_iterations="$(($new_iterations + ${toString dev.yubikey.iterationStep}))"
             ''}
 
-            new_challenge="$(echo -n $new_salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
-
-            new_response="$(ykchalresp -${toString dev.yubikey.slot} -x $new_challenge 2>/dev/null)"
-
             if [ ! -z "$k_user" ]; then
-                new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response | rbtohex)"
+                k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $iterations $response | rbtohex)"
             else
-                new_k_luks="$(echo | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response | rbtohex)"
+                k_luks="$(echo | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $iterations $response | rbtohex)"
             fi
 
-            echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key
-            echo -n "$k_luks" | hextorb | ${cschange} --key-file=- /crypt-ramfs/new_key
+            echo -n "$k_luks" | hextorb | ${csopen} --key-file=-
 
             if [ $? == 0 ]; then
-                echo -ne "$new_salt\n$new_iterations" > /crypt-storage${dev.yubikey.storage.path}
-                sync /crypt-storage${dev.yubikey.storage.path}
+                opened=true
+                ${if luks.reusePassphrases then ''
+                  # We don't rm here because we might reuse it for the next device
+                '' else ''
+                  rm -f /crypt-ramfs/passphrase
+                ''}
+                break
             else
-                echo "Warning: Could not update LUKS key, current challenge persists!"
+                opened=false
+                echo "Authentication failed!"
             fi
+        done
 
-            rm -f /crypt-ramfs/new_key
-            umount /crypt-storage
-        }
+        [ "$opened" == false ] && die "Maximum authentication errors reached"
 
-        open_with_hardware() {
-            if wait_yubikey ${toString dev.yubikey.gracePeriod}; then
-                do_open_yubikey
-            else
-                echo "No YubiKey found, falling back to non-YubiKey open procedure"
-                open_normally
-            fi
-        }
+        echo -n "Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)..."
+        for i in $(seq ${toString dev.yubikey.saltLength}); do
+            byte="$(dd if=/dev/random bs=1 count=1 2>/dev/null | rbtohex)";
+            new_salt="$new_salt$byte";
+            echo -n .
+        done;
+        echo "ok"
+
+        new_iterations="$iterations"
+        ${optionalString (dev.yubikey.iterationStep > 0) ''
+        new_iterations="$(($new_iterations + ${toString dev.yubikey.iterationStep}))"
         ''}
 
-        ${optionalString (luks.gpgSupport && (dev.gpgCard != null)) ''
-
-        do_open_gpg_card() {
-            # Make all of these local to this function
-            # to prevent their values being leaked
-            local pin
-            local opened
-
-            gpg --import /gpg-keys/${dev.device}/pubkey.asc > /dev/null 2> /dev/null
-
-            gpg --card-status > /dev/null 2> /dev/null
-
-            for try in $(seq 3); do
-                echo -n "PIN for GPG Card associated with device ${dev.device}: "
-                pin=
-                while true; do
-                    if [ -e /crypt-ramfs/passphrase ]; then
-                        echo "reused"
-                        pin=$(cat /crypt-ramfs/passphrase)
-                        break
-                    else
-                        # and try reading it from /dev/console with a timeout
-                        IFS= read -t 1 -r pin
-                        if [ -n "$pin" ]; then
-                           ${if luks.reusePassphrases then ''
-                             # remember it for the next device
-                             echo -n "$pin" > /crypt-ramfs/passphrase
-                           '' else ''
-                             # Don't save it to ramfs. We are very paranoid
-                           ''}
-                           echo
-                           break
-                        fi
-                    fi
-                done
-                echo -n "Verifying passphrase for ${dev.device}..."
-                echo -n "$pin" | gpg -q --batch --passphrase-fd 0 --pinentry-mode loopback -d /gpg-keys/${dev.device}/cryptkey.gpg 2> /dev/null | ${csopen} --key-file=- > /dev/null 2> /dev/null
-                if [ $? == 0 ]; then
-                    echo " - success"
-                    ${if luks.reusePassphrases then ''
-                      # we don't rm here because we might reuse it for the next device
-                    '' else ''
-                      rm -f /crypt-ramfs/passphrase
-                    ''}
+        new_challenge="$(echo -n $new_salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
+
+        new_response="$(ykchalresp -${toString dev.yubikey.slot} -x $new_challenge 2>/dev/null)"
+
+        if [ ! -z "$k_user" ]; then
+            new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response | rbtohex)"
+        else
+            new_k_luks="$(echo | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response | rbtohex)"
+        fi
+
+        echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key
+        echo -n "$k_luks" | hextorb | ${cschange} --key-file=- /crypt-ramfs/new_key
+
+        if [ $? == 0 ]; then
+            echo -ne "$new_salt\n$new_iterations" > /crypt-storage${dev.yubikey.storage.path}
+            sync /crypt-storage${dev.yubikey.storage.path}
+        else
+            echo "Warning: Could not update LUKS key, current challenge persists!"
+        fi
+
+        rm -f /crypt-ramfs/new_key
+        umount /crypt-storage
+    }
+
+    open_with_hardware() {
+        if wait_yubikey ${toString dev.yubikey.gracePeriod}; then
+            do_open_yubikey
+        else
+            echo "No YubiKey found, falling back to non-YubiKey open procedure"
+            open_normally
+        fi
+    }
+    ''}
+
+    ${optionalString (luks.gpgSupport && (dev.gpgCard != null)) ''
+
+    do_open_gpg_card() {
+        # Make all of these local to this function
+        # to prevent their values being leaked
+        local pin
+        local opened
+
+        gpg --import /gpg-keys/${dev.device}/pubkey.asc > /dev/null 2> /dev/null
+
+        gpg --card-status > /dev/null 2> /dev/null
+
+        for try in $(seq 3); do
+            echo -n "PIN for GPG Card associated with device ${dev.device}: "
+            pin=
+            while true; do
+                if [ -e /crypt-ramfs/passphrase ]; then
+                    echo "reused"
+                    pin=$(cat /crypt-ramfs/passphrase)
                     break
                 else
-                    echo " - failure"
-                    # ask for a different one
-                    rm -f /crypt-ramfs/passphrase
+                    # and try reading it from /dev/console with a timeout
+                    IFS= read -t 1 -r pin
+                    if [ -n "$pin" ]; then
+                       ${if luks.reusePassphrases then ''
+                         # remember it for the next device
+                         echo -n "$pin" > /crypt-ramfs/passphrase
+                       '' else ''
+                         # Don't save it to ramfs. We are very paranoid
+                       ''}
+                       echo
+                       break
+                    fi
                 fi
             done
-
-            [ "$opened" == false ] && die "Maximum authentication errors reached"
-        }
-
-        open_with_hardware() {
-            if wait_gpgcard ${toString dev.gpgCard.gracePeriod}; then
-                do_open_gpg_card
+            echo -n "Verifying passphrase for ${dev.device}..."
+            echo -n "$pin" | gpg -q --batch --passphrase-fd 0 --pinentry-mode loopback -d /gpg-keys/${dev.device}/cryptkey.gpg 2> /dev/null | ${csopen} --key-file=- > /dev/null 2> /dev/null
+            if [ $? == 0 ]; then
+                echo " - success"
+                ${if luks.reusePassphrases then ''
+                  # we don't rm here because we might reuse it for the next device
+                '' else ''
+                  rm -f /crypt-ramfs/passphrase
+                ''}
+                break
             else
-                echo "No GPG Card found, falling back to normal open procedure"
-                open_normally
+                echo " - failure"
+                # ask for a different one
+                rm -f /crypt-ramfs/passphrase
             fi
-        }
-        ''}
+        done
 
-        ${optionalString (luks.fido2Support && (dev.fido2.credential != null)) ''
-        open_with_hardware() {
-          local passsphrase
-            ${if dev.fido2.passwordLess then ''
-              export passphrase=""
-            '' else ''
-              read -rsp "FIDO2 salt for ${dev.device}: " passphrase
-              echo
-            ''}
-            ${optionalString (lib.versionOlder kernelPackages.kernel.version "5.4") ''
-              echo "On systems with Linux Kernel < 5.4, it might take a while to initialize the CRNG, you might want to use linuxPackages_latest."
-              echo "Please move your mouse to create needed randomness."
-            ''}
-              echo "Waiting for your FIDO2 device..."
-
-            ${optionalString dev.fido2.askForPin ''
-              echo -n "Enter PIN for authenticator: "
-              pin=
-              while true; do
-                  if [ -e /crypt-ramfs/passphrase ]; then
-                      echo "reused"
-                      pin=$(cat /crypt-ramfs/passphrase)
-                      break
-                  else
-                      # Try reading it from /dev/console with a timeout
-                      IFS= read -t 1 -r pin
-                      if [ -n "$pin" ]; then
-                         ${if luks.reusePassphrases then ''
-                           # Remember it for the next device
-                           echo -n "$pin" > /crypt-ramfs/passphrase
-                         '' else ''
-                           # Don't save it to ramfs. We are very paranoid
-                         ''}
-                         echo
-                         break
-                      fi
-                  fi
-              done
-              ''}
-
-              fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} ${optionalString dev.fido2.askForPin "--pin --pin-source=/crypt-ramfs/passphrase"} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
-
-              ${optionalString dev.fido2.askForPin ''
-                rm /crypt-ramfs/passphrase
-              ''}
-
-            if [ $? -ne 0 ]; then
-              echo "No FIDO2 key found, falling back to normal open procedure"
-              open_normally
-            fi
-        }
-      ''}
+        [ "$opened" == false ] && die "Maximum authentication errors reached"
+    }
 
-        # commands to run right before we mount our device
-        ${dev.preOpenCommands}
+    open_with_hardware() {
+        if wait_gpgcard ${toString dev.gpgCard.gracePeriod}; then
+            do_open_gpg_card
+        else
+            echo "No GPG Card found, falling back to normal open procedure"
+            open_normally
+        fi
+    }
+    ''}
+
+    ${optionalString (luks.fido2Support && (dev.fido2.credential != null)) ''
 
-        ${if (luks.yubikeySupport && (dev.yubikey != null)) || (luks.gpgSupport && (dev.gpgCard != null)) || (luks.fido2Support && (dev.fido2.credential != null)) then ''
-        open_with_hardware
+    open_with_hardware() {
+      local passsphrase
+
+        ${if dev.fido2.passwordLess then ''
+          export passphrase=""
         '' else ''
-        open_normally
+          read -rsp "FIDO2 salt for ${dev.device}: " passphrase
+          echo
+        ''}
+        ${optionalString (lib.versionOlder kernelPackages.kernel.version "5.4") ''
+          echo "On systems with Linux Kernel < 5.4, it might take a while to initialize the CRNG, you might want to use linuxPackages_latest."
+          echo "Please move your mouse to create needed randomness."
         ''}
+          echo "Waiting for your FIDO2 device..."
+          ${optionalString dev.fido2.askForPin ''
+            echo -n "Enter PIN for authenticator: "
+            pin=
+            while true; do
+                if [ -e /crypt-ramfs/passphrase ]; then
+                    echo "reused"
+                    pin=$(cat /crypt-ramfs/passphrase)
+                    break
+                else
+                    # Try reading it from /dev/console with a timeout
+                    IFS= read -t 1 -r pin
+                    if [ -n "$pin" ]; then
+                       ${if luks.reusePassphrases then ''
+                         # Remember it for the next device
+                         echo -n "$pin" > /crypt-ramfs/passphrase
+                       '' else ''
+                         # Don't save it to ramfs. We are very paranoid
+                       ''}
+                       echo
+                       break
+                    fi
+                fi
+            done
+            ''}
+            fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} \
+              ${optionalString dev.fido2.askForPin "--pin --pin-source=/crypt-ramfs/passphrase"} \
+              --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
+            ${optionalString dev.fido2.askForPin "rm /crypt-ramfs/passphrase"}
+        if [ $? -ne 0 ]; then
+          echo "No FIDO2 key found, falling back to normal open procedure"
+          open_normally
+        fi
+    }
+    ''}
 
-        # commands to run right after we mounted our device
-        ${dev.postOpenCommands}
-    '';
+    # commands to run right before we mount our device
+    ${dev.preOpenCommands}
+
+    ${if (luks.yubikeySupport && (dev.yubikey != null)) || (luks.gpgSupport && (dev.gpgCard != null)) || (luks.fido2Support && (dev.fido2.credential != null)) then ''
+    open_with_hardware
+    '' else ''
+    open_normally
+    ''}
+
+    # commands to run right after we mounted our device
+    ${dev.postOpenCommands}
+  '';
 
   askPass = pkgs.writeScriptBin "cryptsetup-askpass" ''
     #!/bin/sh
@@ -528,20 +525,9 @@ in
     boot.initrd.luks.cryptoModules = mkOption {
       type = types.listOf types.str;
       default =
-        [
-          "aes"
-          "aes_generic"
-          "blowfish"
-          "twofish"
-          "serpent"
-          "cbc"
-          "xts"
-          "lrw"
-          "sha1"
-          "sha256"
-          "sha512"
-          "af_alg"
-          "algif_skcipher"
+        [ "aes" "aes_generic" "blowfish" "twofish"
+          "serpent" "cbc" "xts" "lrw" "sha1" "sha256" "sha512"
+          "af_alg" "algif_skcipher"
         ];
       description = ''
         A list of cryptographic kernel modules needed to decrypt the root device(s).
@@ -586,277 +572,276 @@ in
       '';
 
       type = with types; attrsOf (submodule (
-        { name, ... }: {
-          options = {
-
-            name = mkOption {
-              visible = false;
-              default = name;
-              example = "luksroot";
-              type = types.str;
-              description = "Name of the unencrypted device in <filename>/dev/mapper</filename>.";
-            };
+        { name, ... }: { options = {
+
+          name = mkOption {
+            visible = false;
+            default = name;
+            example = "luksroot";
+            type = types.str;
+            description = "Name of the unencrypted device in <filename>/dev/mapper</filename>.";
+          };
 
-            device = mkOption {
-              example = "/dev/disk/by-uuid/430e9eff-d852-4f68-aa3b-2fa3599ebe08";
-              type = types.str;
-              description = "Path of the underlying encrypted block device.";
-            };
+          device = mkOption {
+            example = "/dev/disk/by-uuid/430e9eff-d852-4f68-aa3b-2fa3599ebe08";
+            type = types.str;
+            description = "Path of the underlying encrypted block device.";
+          };
 
-            header = mkOption {
-              default = null;
-              example = "/root/header.img";
-              type = types.nullOr types.str;
-              description = ''
-                The name of the file or block device that
-                should be used as header for the encrypted device.
-              '';
-            };
+          header = mkOption {
+            default = null;
+            example = "/root/header.img";
+            type = types.nullOr types.str;
+            description = ''
+              The name of the file or block device that
+              should be used as header for the encrypted device.
+            '';
+          };
 
-            keyFile = mkOption {
-              default = null;
-              example = "/dev/sdb1";
-              type = types.nullOr types.str;
-              description = ''
-                The name of the file (can be a raw device or a partition) that
-                should be used as the decryption key for the encrypted device. If
-                not specified, you will be prompted for a passphrase instead.
-              '';
-            };
+          keyFile = mkOption {
+            default = null;
+            example = "/dev/sdb1";
+            type = types.nullOr types.str;
+            description = ''
+              The name of the file (can be a raw device or a partition) that
+              should be used as the decryption key for the encrypted device. If
+              not specified, you will be prompted for a passphrase instead.
+            '';
+          };
 
-            keyFileSize = mkOption {
-              default = null;
-              example = 4096;
-              type = types.nullOr types.int;
-              description = ''
-                The size of the key file. Use this if only the beginning of the
-                key file should be used as a key (often the case if a raw device
-                or partition is used as key file). If not specified, the whole
-                <literal>keyFile</literal> will be used decryption, instead of just
-                the first <literal>keyFileSize</literal> bytes.
-              '';
-            };
+          keyFileSize = mkOption {
+            default = null;
+            example = 4096;
+            type = types.nullOr types.int;
+            description = ''
+              The size of the key file. Use this if only the beginning of the
+              key file should be used as a key (often the case if a raw device
+              or partition is used as key file). If not specified, the whole
+              <literal>keyFile</literal> will be used decryption, instead of just
+              the first <literal>keyFileSize</literal> bytes.
+            '';
+          };
 
-            keyFileOffset = mkOption {
+          keyFileOffset = mkOption {
+            default = null;
+            example = 4096;
+            type = types.nullOr types.int;
+            description = ''
+              The offset of the key file. Use this in combination with
+              <literal>keyFileSize</literal> to use part of a file as key file
+              (often the case if a raw device or partition is used as a key file).
+              If not specified, the key begins at the first byte of
+              <literal>keyFile</literal>.
+            '';
+          };
+
+          # FIXME: get rid of this option.
+          preLVM = mkOption {
+            default = true;
+            type = types.bool;
+            description = "Whether the luksOpen will be attempted before LVM scan or after it.";
+          };
+
+          allowDiscards = mkOption {
+            default = false;
+            type = types.bool;
+            description = ''
+              Whether to allow TRIM requests to the underlying device. This option
+              has security implications; please read the LUKS documentation before
+              activating it.
+              This option is incompatible with authenticated encryption (dm-crypt
+              stacked over dm-integrity).
+            '';
+          };
+
+          bypassWorkqueues = mkOption {
+            default = false;
+            type = types.bool;
+            description = ''
+              Whether to bypass dm-crypt's internal read and write workqueues.
+              Enabling this should improve performance on SSDs; see
+              <link xlink:href="https://wiki.archlinux.org/index.php/Dm-crypt/Specialties#Disable_workqueue_for_increased_solid_state_drive_(SSD)_performance">here</link>
+              for more information. Needs Linux 5.9 or later.
+            '';
+          };
+
+          fallbackToPassword = mkOption {
+            default = false;
+            type = types.bool;
+            description = ''
+              Whether to fallback to interactive passphrase prompt if the keyfile
+              cannot be found. This will prevent unattended boot should the keyfile
+              go missing.
+            '';
+          };
+
+          gpgCard = mkOption {
+            default = null;
+            description = ''
+              The option to use this LUKS device with a GPG encrypted luks password by the GPG Smartcard.
+              If null (the default), GPG-Smartcard will be disabled for this device.
+            '';
+
+            type = with types; nullOr (submodule {
+              options = {
+                gracePeriod = mkOption {
+                  default = 10;
+                  type = types.int;
+                  description = "Time in seconds to wait for the GPG Smartcard.";
+                };
+
+                encryptedPass = mkOption {
+                  type = types.path;
+                  description = "Path to the GPG encrypted passphrase.";
+                };
+
+                publicKey = mkOption {
+                  type = types.path;
+                  description = "Path to the Public Key.";
+                };
+              };
+            });
+          };
+
+          fido2 = {
+            credential = mkOption {
               default = null;
-              example = 4096;
-              type = types.nullOr types.int;
-              description = ''
-                The offset of the key file. Use this in combination with
-                <literal>keyFileSize</literal> to use part of a file as key file
-                (often the case if a raw device or partition is used as a key file).
-                If not specified, the key begins at the first byte of
-                <literal>keyFile</literal>.
-              '';
+              example = "f1d00200d8dc783f7fb1e10ace8da27f8312d72692abfca2f7e4960a73f48e82e1f7571f6ebfcee9fb434f9886ccc8fcc52a6614d8d2";
+              type = types.nullOr types.str;
+              description = "The FIDO2 credential ID.";
             };
 
-            # FIXME: get rid of this option.
-            preLVM = mkOption {
-              default = true;
-              type = types.bool;
-              description = "Whether the luksOpen will be attempted before LVM scan or after it.";
+            gracePeriod = mkOption {
+              default = 10;
+              type = types.int;
+              description = "Time in seconds to wait for the FIDO2 key.";
             };
 
-            allowDiscards = mkOption {
+            passwordLess = mkOption {
               default = false;
               type = types.bool;
               description = ''
-                Whether to allow TRIM requests to the underlying device. This option
-                has security implications; please read the LUKS documentation before
-                activating it.
-                This option is incompatible with authenticated encryption (dm-crypt
-                stacked over dm-integrity).
-              '';
-            };
+                Defines whatever to use an empty string as a default salt.
 
-            bypassWorkqueues = mkOption {
-              default = false;
-              type = types.bool;
-              description = ''
-                Whether to bypass dm-crypt's internal read and write workqueues.
-                Enabling this should improve performance on SSDs; see
-                <link xlink:href="https://wiki.archlinux.org/index.php/Dm-crypt/Specialties#Disable_workqueue_for_increased_solid_state_drive_(SSD)_performance">here</link>
-                for more information. Needs Linux 5.9 or later.
+                Enable only when your device is PIN protected, such as <link xlink:href="https://trezor.io/">Trezor</link>.
               '';
             };
 
-            fallbackToPassword = mkOption {
+            askForPin = mkOption {
               default = false;
               type = types.bool;
               description = ''
-                Whether to fallback to interactive passphrase prompt if the keyfile
-                cannot be found. This will prevent unattended boot should the keyfile
-                go missing.
-              '';
-            };
+                For use with the <literal>passwordLess</literal> option if your device requires a pin.
 
-            gpgCard = mkOption {
-              default = null;
-              description = ''
-                The option to use this LUKS device with a GPG encrypted luks password by the GPG Smartcard.
-                If null (the default), GPG-Smartcard will be disabled for this device.
+                Enable only when your device is PIN protected, such as is configurable with <link xlink:href="https://www.yubico.com/">Yubikey</link>.
               '';
-
-              type = with types; nullOr (submodule {
-                options = {
-                  gracePeriod = mkOption {
-                    default = 10;
-                    type = types.int;
-                    description = "Time in seconds to wait for the GPG Smartcard.";
-                  };
-
-                  encryptedPass = mkOption {
-                    type = types.path;
-                    description = "Path to the GPG encrypted passphrase.";
-                  };
-
-                  publicKey = mkOption {
-                    type = types.path;
-                    description = "Path to the Public Key.";
-                  };
-                };
-              });
             };
+          };
 
-            fido2 = {
-              credential = mkOption {
-                default = null;
-                example = "f1d00200d8dc783f7fb1e10ace8da27f8312d72692abfca2f7e4960a73f48e82e1f7571f6ebfcee9fb434f9886ccc8fcc52a6614d8d2";
-                type = types.nullOr types.str;
-                description = "The FIDO2 credential ID.";
-              };
-
-              gracePeriod = mkOption {
-                default = 10;
-                type = types.int;
-                description = "Time in seconds to wait for the FIDO2 key.";
-              };
-
-              passwordLess = mkOption {
-                default = false;
-                type = types.bool;
-                description = ''
-                  Defines whatever to use an empty string as a default salt.
 
-                  Enable only when your device is PIN protected, such as <link xlink:href="https://trezor.io/">Trezor</link>.
-                '';
-              };
+          yubikey = mkOption {
+            default = null;
+            description = ''
+              The options to use for this LUKS device in YubiKey-PBA.
+              If null (the default), YubiKey-PBA will be disabled for this device.
+            '';
 
-              askForPin = mkOption {
-                default = false;
-                type = types.bool;
-                description = ''
-                  For use with the <literal>passwordLess</literal> option if your device requires a pin.
+            type = with types; nullOr (submodule {
+              options = {
+                twoFactor = mkOption {
+                  default = true;
+                  type = types.bool;
+                  description = "Whether to use a passphrase and a YubiKey (true), or only a YubiKey (false).";
+                };
 
-                  Enable only when your device is PIN protected, such as is configurable with <link xlink:href="https://www.yubico.com/">Yubikey</link>.
-                '';
-              };
-            };
+                slot = mkOption {
+                  default = 2;
+                  type = types.int;
+                  description = "Which slot on the YubiKey to challenge.";
+                };
 
-            yubikey = mkOption {
-              default = null;
-              description = ''
-                The options to use for this LUKS device in YubiKey-PBA.
-                If null (the default), YubiKey-PBA will be disabled for this device.
-              '';
+                saltLength = mkOption {
+                  default = 16;
+                  type = types.int;
+                  description = "Length of the new salt in byte (64 is the effective maximum).";
+                };
 
-              type = with types; nullOr (submodule {
-                options = {
-                  twoFactor = mkOption {
-                    default = true;
-                    type = types.bool;
-                    description = "Whether to use a passphrase and a YubiKey (true), or only a YubiKey (false).";
-                  };
+                keyLength = mkOption {
+                  default = 64;
+                  type = types.int;
+                  description = "Length of the LUKS slot key derived with PBKDF2 in byte.";
+                };
 
-                  slot = mkOption {
-                    default = 2;
-                    type = types.int;
-                    description = "Which slot on the YubiKey to challenge.";
-                  };
+                iterationStep = mkOption {
+                  default = 0;
+                  type = types.int;
+                  description = "How much the iteration count for PBKDF2 is increased at each successful authentication.";
+                };
 
-                  saltLength = mkOption {
-                    default = 16;
-                    type = types.int;
-                    description = "Length of the new salt in byte (64 is the effective maximum).";
-                  };
+                gracePeriod = mkOption {
+                  default = 10;
+                  type = types.int;
+                  description = "Time in seconds to wait for the YubiKey.";
+                };
 
-                  keyLength = mkOption {
-                    default = 64;
-                    type = types.int;
-                    description = "Length of the LUKS slot key derived with PBKDF2 in byte.";
-                  };
+                /* TODO: Add to the documentation of the current module:
 
-                  iterationStep = mkOption {
-                    default = 0;
-                    type = types.int;
-                    description = "How much the iteration count for PBKDF2 is increased at each successful authentication.";
+                   Options related to the storing the salt.
+                */
+                storage = {
+                  device = mkOption {
+                    default = "/dev/sda1";
+                    type = types.path;
+                    description = ''
+                      An unencrypted device that will temporarily be mounted in stage-1.
+                      Must contain the current salt to create the challenge for this LUKS device.
+                    '';
                   };
 
-                  gracePeriod = mkOption {
-                    default = 10;
-                    type = types.int;
-                    description = "Time in seconds to wait for the YubiKey.";
+                  fsType = mkOption {
+                    default = "vfat";
+                    type = types.str;
+                    description = "The filesystem of the unencrypted device.";
                   };
 
-                  /* TODO: Add to the documentation of the current module:
-
-                    Options related to the storing the salt.
-                  */
-                  storage = {
-                    device = mkOption {
-                      default = "/dev/sda1";
-                      type = types.path;
-                      description = ''
-                        An unencrypted device that will temporarily be mounted in stage-1.
-                        Must contain the current salt to create the challenge for this LUKS device.
-                      '';
-                    };
-
-                    fsType = mkOption {
-                      default = "vfat";
-                      type = types.str;
-                      description = "The filesystem of the unencrypted device.";
-                    };
-
-                    path = mkOption {
-                      default = "/crypt-storage/default";
-                      type = types.str;
-                      description = ''
-                        Absolute path of the salt on the unencrypted device with
-                        that device's root directory as "/".
-                      '';
-                    };
+                  path = mkOption {
+                    default = "/crypt-storage/default";
+                    type = types.str;
+                    description = ''
+                      Absolute path of the salt on the unencrypted device with
+                      that device's root directory as "/".
+                    '';
                   };
                 };
-              });
-            };
+              };
+            });
+          };
 
-            preOpenCommands = mkOption {
-              type = types.lines;
-              default = "";
-              example = ''
-                mkdir -p /tmp/persistent
-                mount -t zfs rpool/safe/persistent /tmp/persistent
-              '';
-              description = ''
-                Commands that should be run right before we try to mount our LUKS device.
-                This can be useful, if the keys needed to open the drive is on another partion.
-              '';
-            };
+          preOpenCommands = mkOption {
+            type = types.lines;
+            default = "";
+            example = ''
+              mkdir -p /tmp/persistent
+              mount -t zfs rpool/safe/persistent /tmp/persistent
+            '';
+            description = ''
+              Commands that should be run right before we try to mount our LUKS device.
+              This can be useful, if the keys needed to open the drive is on another partion.
+            '';
+          };
 
-            postOpenCommands = mkOption {
-              type = types.lines;
-              default = "";
-              example = ''
-                umount /tmp/persistent
-              '';
-              description = ''
-                Commands that should be run right after we have mounted our LUKS device.
-              '';
-            };
+          postOpenCommands = mkOption {
+            type = types.lines;
+            default = "";
+            example = ''
+              umount /tmp/persistent
+            '';
+            description = ''
+              Commands that should be run right after we have mounted our LUKS device.
+            '';
           };
-        }
-      ));
+        };
+      }));
     };
 
     boot.initrd.luks.gpgSupport = mkOption {
@@ -871,10 +856,10 @@ in
       default = false;
       type = types.bool;
       description = ''
-        Enables support for authenticating with a YubiKey on LUKS devices.
-        See the NixOS wiki for information on how to properly setup a LUKS device
-        and a YubiKey to work with this feature.
-      '';
+            Enables support for authenticating with a YubiKey on LUKS devices.
+            See the NixOS wiki for information on how to properly setup a LUKS device
+            and a YubiKey to work with this feature.
+          '';
     };
 
     boot.initrd.luks.fido2Support = mkOption {
@@ -887,40 +872,37 @@ in
 
   };
 
-  config = mkIf (luks.devices != { } || luks.forceLuksSupportInInitrd) {
+  config = mkIf (luks.devices != {} || luks.forceLuksSupportInInitrd) {
 
     assertions =
-      [{
-        assertion = !(luks.gpgSupport && luks.yubikeySupport);
-        message = "YubiKey and GPG Card may not be used at the same time.";
-      }
+      [ { assertion = !(luks.gpgSupport && luks.yubikeySupport);
+          message = "YubiKey and GPG Card may not be used at the same time.";
+        }
 
-        {
-          assertion = !(luks.gpgSupport && luks.fido2Support);
+        { assertion = !(luks.gpgSupport && luks.fido2Support);
           message = "FIDO2 and GPG Card may not be used at the same time.";
         }
 
-        {
-          assertion = !(luks.fido2Support && luks.yubikeySupport);
+        { assertion = !(luks.fido2Support && luks.yubikeySupport);
           message = "FIDO2 and YubiKey may not be used at the same time.";
         }
 
-        {
-          assertion = any (dev: dev.bypassWorkqueues) (attrValues luks.devices)
-            -> versionAtLeast kernelPackages.kernel.version "5.9";
+        { assertion = any (dev: dev.bypassWorkqueues) (attrValues luks.devices)
+                      -> versionAtLeast kernelPackages.kernel.version "5.9";
           message = "boot.initrd.luks.devices.<name>.bypassWorkqueues is not supported for kernels older than 5.9";
-        }];
+        }
+      ];
 
     # actually, sbp2 driver is the one enabling the DMA attack, but this needs to be tested
     boot.blacklistedKernelModules = optionals luks.mitigateDMAAttacks
-      [ "firewire_ohci" "firewire_core" "firewire_sbp2" ];
+      ["firewire_ohci" "firewire_core" "firewire_sbp2"];
 
     # Some modules that may be needed for mounting anything ciphered
     boot.initrd.availableKernelModules = [ "dm_mod" "dm_crypt" "cryptd" "input_leds" ]
       ++ luks.cryptoModules
       # workaround until https://marc.info/?l=linux-crypto-vger&m=148783562211457&w=4 is merged
       # remove once 'modprobe --show-depends xts' shows ecb as a dependency
-      ++ (if builtins.elem "xts" luks.cryptoModules then [ "ecb" ] else [ ]);
+      ++ (if builtins.elem "xts" luks.cryptoModules then ["ecb"] else []);
 
     # copy the cryptsetup binary and it's dependencies
     boot.initrd.extraUtilsCommands = ''
