From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Wed, 08 Sep 2021 16:40:58 +0000
Message-ID: <133550.c915395948@nixpkgs.nixlore.dev>
In-Reply-To: <133550@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#issuecomment-915395948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking more closely, I /think/ we need to fix things around `FWUPD_FUZZINGSRCDIR` rather than `TESTDATADIR_DST`, as that's the (hardcoded) path `wacom-usb-self-test` and `synaptics-prometheus-self-test` fail on. There's also `redfish-self-test` that fails in the default config, as we do not build redfish support normally, but that's not related to those failures.

The issue is that we want the tests to work both at build time and when installed. (Well, we do not run tests at build time but upstream does so we need that in order for the patch to be upstreamable.)

The proper solution likely involves [`g_test_build_filename` function](https://docs.gtk.org/glib/func.test_build_filename.html) and yes, the files will need to be installed. (We should probably add CI workflow that runs installed tests upstream, since this is not the first time the installed tests were broken.)


> However, even after disabling those tests, I see a different failure that I don't really know where to start on:

Only the lines above `FAIL: fwupd/fwupdmgr.test (Child process exited with code 1)` are relevant. 

Passing `testRunnerFlags = "fwupd/fwupdmgr.test";` to `makeInstalledTest` in `nixos/tests/installed-tests/fwupd.nix` might reduce the noise.
