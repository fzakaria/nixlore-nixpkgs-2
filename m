From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Crossfixes
Date: Mon, 07 Nov 2022 21:31:26 +0000
Message-ID: <200078.c1306222928@nixpkgs.nixlore.dev>
In-Reply-To: <200078@nixpkgs.nixlore.dev>
References: <200078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200078#issuecomment-1306222928
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar fyi `glib-networking.tests.installedTests` fails but its not caused by this PR
```
vm-test-run-glib-networking> Running test: glib-networking/certificate-gnutls.test
vm-test-run-glib-networking> # random seed: R02S2c03f7a14171b1db2a5d1bbfd08e9bf8
vm-test-run-glib-networking> # GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation gnutls (GTlsBackendGnutls) for ?gio-tls-backend?
vm-test-run-glib-networking> Bail out! GLib-Net:ERROR:../tls/tests/certificate.c:929:main: assertion failed: (gnutls_pkcs11_add_provider (module_path, NULL) == GNUTLS_E_SUCCESS)
vm-test-run-glib-networking> FAIL: glib-networking/certificate-gnutls.test (Child process killed by signal 6)
vm-test-run-glib-networking> Running test: glib-networking/environment-libproxy.test
vm-test-run-glib-networking> Executing: glib-networking/environment-libproxy.test
vm-test-run-glib-networking> # random seed: R02Seca6cdf72cd2209ad0f65bda86fef497
vm-test-run-glib-networking> 1..3
vm-test-run-glib-networking> # Start of proxy tests
vm-test-run-glib-networking> # Start of environment tests
vm-test-run-glib-networking> ok 1 /proxy/environment/uri
vm-test-run-glib-networking> ok 2 /proxy/environment/socks
vm-test-run-glib-networking> ok 3 /proxy/environment/ignore
vm-test-run-glib-networking> # End of environment tests
vm-test-run-glib-networking> # End of proxy tests
vm-test-run-glib-networking> PASS: glib-networking/environment-libproxy.test
vm-test-run-glib-networking> SUMMARY: total=6; passed=4; skipped=0; failed=2; user=2.0s; system=0.7s; maxrss=41152
vm-test-run-glib-networking> FAIL: glib-networking/connection-gnutls.test (Child process killed by signal 6)
vm-test-run-glib-networking> FAIL: glib-networking/certificate-gnutls.test (Child process killed by signal 6)
vm-test-run-glib-networking> cleanup
vm-test-run-glib-networking> kill machine (pid 8)
vm-test-run-glib-networking> machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/xcaaly5shfy227ffs8nipxrd49b56iqq-python3-3.10.8/bin/python3.10)
vm-test-run-glib-networking> (finished: cleanup, in 0.21 seconds)
vm-test-run-glib-networking> Traceback (most recent call last):
vm-test-run-glib-networking>   File "/nix/store/wmimjvsw82dj7mj5vrvqsz3wyc7zgjyq-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-glib-networking>     sys.exit(main())
vm-test-run-glib-networking>   File "/nix/store/wmimjvsw82dj7mj5vrvqsz3wyc7zgjyq-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 114, in main
vm-test-run-glib-networking>     driver.run_tests()
vm-test-run-glib-networking>   File "/nix/store/wmimjvsw82dj7mj5vrvqsz3wyc7zgjyq-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 146, in run_tests
vm-test-run-glib-networking>     self.test_script()
vm-test-run-glib-networking>   File "/nix/store/wmimjvsw82dj7mj5vrvqsz3wyc7zgjyq-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in test_script
vm-test-run-glib-networking>     exec(self.tests, symbols, None)
vm-test-run-glib-networking>   File "<string>", line 1, in <module>
vm-test-run-glib-networking>   File "/nix/store/wmimjvsw82dj7mj5vrvqsz3wyc7zgjyq-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 600, in succeed
vm-test-run-glib-networking>     raise Exception(
vm-test-run-glib-networking> Exception: command `gnome-desktop-testing-runner  -d '/nix/store/jxvx7z8haw58hff2dwlvz31kam5yxc8l-glib-networking-2.74.0-installedTests/share'` failed (exit code 2)
```
