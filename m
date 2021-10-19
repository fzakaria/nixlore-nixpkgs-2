From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Tue, 19 Oct 2021 04:26:36 +0000
Message-ID: <133550.c946356989@nixpkgs.nixlore.dev>
In-Reply-To: <133550@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#issuecomment-946356989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fwupd.test` now passes but `fwupdmgr.test` still does not. Looks like the tests are trying to enable the `fwupd-tests` remote, even though it is already enabled in the config file:

```
Running test: fwupd/fwupdmgr.test
Getting the list of remotes...
Executing: fwupd/fwupdmgr.test
WARNING: The daemon has loaded 3rd party code and is no longer supported by the upstream developers!
WARNING: UEFI firmware can not be updated in legacy BIOS mode
  See https://github.com/fwupd/fwupd/wiki/PluginFlag:legacy-bios for more information.
Standard PC (i440FX + PIIX, 1996)
│
├─Linux Vendor Firmware Service (testing):
│     Remote ID:          lvfs-testing
│     Type:               download
│     Keyring:            jcat
│     Enabled:            false
│     Priority:           1
│     Filename:           /var/lib/fwupd/remotes.d/lvfs-testing/metadata.xml.gz
│     Filename Signature: /var/lib/fwupd/remotes.d/lvfs-testing/metadata.xml.gz.jcat
│     Filename Source:    /etc/fwupd/remotes.d/lvfs-testing.conf
│     Metadata URI:       https://cdn.fwupd.org/downloads/firmware-testing.xml.gz
│     Metadata Signature: https://cdn.fwupd.org/downloads/firmware-testing.xml.gz.jcat
│     Report URI:         https://fwupd.org/lvfs/firmware/report
│     Automatic Reporting:false
│   
├─Enable UEFI capsule updates on Dell systems:
│     Remote ID:          dell-esrt
│     Type:               local
│     Keyring:            none
│     Enabled:            true
│     Filename:           /nix/store/f55cbza10dgza3vv4n13kbvxw0gmsv1s-fwupd-1.7.0/share/fwupd/remotes.d/dell-esrt/metadata.xml
│     Filename Source:    /etc/fwupd/remotes.d/dell-esrt.conf
│   
├─fwupd test suite:
│     Remote ID:          fwupd-tests
│     Type:               local
│     Keyring:            none
│     Enabled:            true
│     Filename:           /nix/store/78hzj51z7i2j2rl2faa9grv6p5ynwpqy-fwupd-1.7.0-installedTests/share/installed-tests/fwupd/fwupd-tests.xml
│     Filename Source:    /etc/fwupd/remotes.d/fwupd-tests.conf
│   
├─Linux Vendor Firmware Service:
│     Remote ID:          lvfs
│     Type:               download
│     Keyring:            jcat
│     Enabled:            true
│     Filename:           /var/lib/fwupd/remotes.d/lvfs/metadata.xml.gz
│     Filename Signature: /var/lib/fwupd/remotes.d/lvfs/metadata.xml.gz.jcat
│     Filename Source:    /etc/fwupd/remotes.d/lvfs.conf
│     Metadata URI:       https://cdn.fwupd.org/downloads/firmware.xml.gz
│     Metadata Signature: https://cdn.fwupd.org/downloads/firmware.xml.gz.jcat
│     Report URI:         https://fwupd.org/lvfs/firmware/report
│     Automatic Reporting:false
│   
├─Vendor:
│     Remote ID:          vendor
│     Type:               local
│     Keyring:            none
│     Enabled:            false
│     Filename:           /nix/store/f55cbza10dgza3vv4n13kbvxw0gmsv1s-fwupd-1.7.0/share/fwupd/remotes.d/vendor/vendor.xml.gz
│     Filename Source:    /etc/fwupd/remotes.d/vendor.conf
│   
└─Vendor (Automatic):
      Remote ID:          vendor-directory
      Type:               directory
      Keyring:            none
      Enabled:            false
      Filename:           /nix/store/f55cbza10dgza3vv4n13kbvxw0gmsv1s-fwupd-1.7.0/share/fwupd/remotes.d/vendor/firmware
      Filename Source:    /etc/fwupd/remotes.d/vendor-directory.conf
    
Enabling fwupd-tests remote...
WARNING: The daemon has loaded 3rd party code and is no longer supported by the upstream developers!
WARNING: UEFI firmware can not be updated in legacy BIOS mode
  See https://github.com/fwupd/fwupd/wiki/PluginFlag:legacy-bios for more information.
Authenticating…          [-                                      ]
Authenticating…          [***************************************]
Failed to create file “/etc/fwupd/remotes.d/fwupd-tests.conf.0RZXA1”: Read-only file system
-- Journal begins at Tue 2021-10-19 04:16:17 UTC, ends at Tue 2021-10-19 04:16:56 UTC. --
Oct 19 04:16:50 machine systemd[1]: Starting Firmware update daemon...
Oct 19 04:16:54 machine fwupd[935]: 04:16:54:0127 FuEngine             invalid has incorrect built version invalid
Oct 19 04:16:56 machine systemd[1]: Started Firmware update daemon.
FAIL: fwupd/fwupdmgr.test (Child process exited with code 1)

```

Possibly regression caused by https://github.com/fwupd/fwupd/commit/836d9e9568eab5a4758a1df797cb870b26b499f6?
