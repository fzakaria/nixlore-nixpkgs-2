From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Wed, 08 Sep 2021 14:28:20 +0000
Message-ID: <133550.c915289117@nixpkgs.nixlore.dev>
In-Reply-To: <133550@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#issuecomment-915289117
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so hopefully I won't forget to run tests every single time in the future as I have so far.

Looking more closely, I /think/ we need to fix things around `FWUPD_FUZZINGSRCDIR` rather than `TESTDATADIR_DST`, as that's the (hardcoded) path `wacom-usb-self-test` and `synaptics-prometheus-self-test` fail on. There's also `redfish-self-test` that fails in the default config, as we do not build redfish support normally, but that's not related to those failures.

I'm not sure how to fix that up. Should I be installing the fuzzing files as part of the `installedTests` output and patching https://github.com/fwupd/fwupd/blob/1210aa4ae7a8bddfe4d0071736c1285f17136faa/meson.build#L511 ?

However, even after disabling those tests, I see a different failure that I don't really know where to start on:
```
Failed to create file “/etc/fwupd/remotes.d/fwupd-tests.conf.VSML90”: Read-only file system
-- Journal begins at Wed 2021-09-08 14:07:28 UTC, ends at Wed 2021-09-08 14:07:52 UTC. --
Sep 08 14:07:49 machine systemd[1]: Starting Firmware update daemon...
Sep 08 14:07:51 machine fwupd[934]: 14:07:51:0162 FuEngine             invalid has incorrect built version invalid
Sep 08 14:07:52 machine systemd[1]: Started Firmware update daemon.
FAIL: fwupd/fwupdmgr.test (Child process exited with code 1)
SUMMARY: total=2; passed=1; skipped=0; failed=1; user=0.2s; system=0.5s; maxrss=15772
FAIL: fwupd/fwupdmgr.test (Child process exited with code 1)

Traceback (most recent call last):
  File "/nix/store/9mbn9r1a3pcjb03x5rmnq48hka91p1y4-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1096, in <module>
    run_tests(interactive)
  File "/nix/store/9mbn9r1a3pcjb03x5rmnq48hka91p1y4-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 933, in run_tests
    test_script()
  File "/nix/store/9mbn9r1a3pcjb03x5rmnq48hka91p1y4-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1092, in test_script
    exec(testscript, symbols, None)
  File "<string>", line 1, in <module>
  File "/nix/store/9mbn9r1a3pcjb03x5rmnq48hka91p1y4-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 482, in succeed
    raise Exception(
Exception: command `gnome-desktop-testing-runner  -d '/nix/store/0bp0mrgwa103z4hykz0q4kn70xr8k2mb-fwupd-1.6.3-installedTests/share'` failed (exit code 2)
cleaning up
killing machine (pid 9)
(0.00 seconds)
builder for '/nix/store/slkgjvdv5l6amsrgxms2gfxnxxl6c0d7-vm-test-run-fwupd-1.6.3.drv' failed with exit code 1
```
Do you have any suggestions?
