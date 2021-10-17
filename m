From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sun, 17 Oct 2021 18:53:22 +0000
Message-ID: <141913.c945175814@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945175814
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's one:
```
vm-test-run-test-bundle_system-norevokefs.wrap> Executing: flatpak/test-bundle@system-norevokefs.wrap.test
vm-test-run-test-bundle_system-norevokefs.wrap> Installation complete.
vm-test-run-test-bundle_system-norevokefs.wrap> ok create bundles client-side
vm-test-run-test-bundle_system-norevokefs.wrap> ================ test-bundle.sh:45 - create bundles client-side ================
vm-test-run-test-bundle_system-norevokefs.wrap> 1.              org.test.Hello  master  r
vm-test-run-test-bundle_system-norevokefs.wrap> 2.              org.test.Hello.Locale   master  r
vm-test-run-test-bundle_system-norevokefs.wrap> Uninstall complete.
vm-test-run-test-bundle_system-norevokefs.wrap> 127.0.0.1 - - [17/Oct/2021 18:48:43] "GET /test/summary.idx HTTP/1.1" 200 -
vm-test-run-test-bundle_system-norevokefs.wrap> 127.0.0.1 - - [17/Oct/2021 18:48:43] "GET /test/summaries/dce5b324208bdf64c3596eb2b72f3d699d9a3fbc2628a30c2a24cbb38e2189aa.idx.sig HTTP/1.1" 200 -
vm-test-run-test-bundle_system-norevokefs.wrap> 127.0.0.1 - - [17/Oct/2021 18:48:43] "GET /test/summaries/ab407c05bab8bb791970a84c4212e2d22160b6de2f0f5aac78316d3e83c07949.gz HTTP/1.1" 200 -
vm-test-run-test-bundle_system-norevokefs.wrap> 1.              org.test.Hello.Locale   master  i       hello-origin    < 299 bytes (partial)
vm-test-run-test-bundle_system-norevokefs.wrap> 2.              org.test.Hello  master  i       hello-origin    0 bytes
vm-test-run-test-bundle_system-norevokefs.wrap> Installing 1/2…
vm-test-run-test-bundle_system-norevokefs.wrap> Installing 1/2…                        0%  0 bytes/s
vm-test-run-test-bundle_system-norevokefs.wrap> Installation complete.
vm-test-run-test-bundle_system-norevokefs.wrap> # [Desktop Entry]
vm-test-run-test-bundle_system-norevokefs.wrap> # Version=1.0
vm-test-run-test-bundle_system-norevokefs.wrap> # Type=Application
vm-test-run-test-bundle_system-norevokefs.wrap> # Name=Hello
vm-test-run-test-bundle_system-norevokefs.wrap> # Exec=flatpak run --branch=master --arch=x86_64 --command=hello.sh org.test.Hello
vm-test-run-test-bundle_system-norevokefs.wrap> # Icon=org.test.Hello
vm-test-run-test-bundle_system-norevokefs.wrap> # MimeType=x-test/Hello;
vm-test-run-test-bundle_system-norevokefs.wrap> # X-Flatpak=org.test.Hello
vm-test-run-test-bundle_system-norevokefs.wrap> File '/tmp/test-flatpak-osKlsL/system/exports/share/applications/org.test.Hello.desktop' doesn't match regexp '^Exec=.*/flatpak run --branch=master --arch=x86_64 --command=hello\.sh org\.test\.Hello$' at test-bundle.sh:70
vm-test-run-test-bundle_system-norevokefs.wrap> OK closing connection
vm-test-run-test-bundle_system-norevokefs.wrap> fusermount: failed to unmount /tmp/test-flatpak-osKlsL/runtime/doc: No such file or directory
vm-test-run-test-bundle_system-norevokefs.wrap> FAIL: flatpak/test-bundle@system-norevokefs.wrap.test (Child process exited with code 1)
```
The extra `/` in the regexp is failing in this case. Should we be patching the tests?
