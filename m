From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Sun, 17 Aug 2025 22:52:27 +0000
Message-ID: <250003.c3194704372@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3194704372
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbiel ZFS is different, it has its own timeout for importing the pool. Unfortunately I don't think we have a way to configure that timeout right now. You can fix it by setting:

```
boot.initrd.systemd.services.zfs-import-rpool = {
  after = [ "cryptsetup.target" ];
  wants = [ "cryptsetup.target" ];
};
```

The solution using `boot.initrd.systemd.settings.Manager.DefaultDeviceTimeoutSec` wouldn't help in the ZFS case, because ZFS is not using the systemd device timeout; like I said it has its own separate timeout. But for the sake of completeness, the `settings` option style is new in unstable; on 25.05 it would be:

```
boot.initrd.systemd.extraConfig = ''
  DefaultDeviceTmeoutSec=infinity
'';
```
