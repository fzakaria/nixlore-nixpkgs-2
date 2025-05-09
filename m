From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Fri, 09 May 2025 01:34:50 +0000
Message-ID: <250003.c2864848158@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-2864848158
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround would be to add the same infinity timeout that systemd adds to the LUKS dm-crypt mapper.

```
boot.initrd.systemd.units."dev-vg-lv.device" = {
  overrideStrategy = "asDropin";
  text = ''
    [Unit]
    JobTimeoutSec=infinity
  '';
};
```

Or just set the default device timeout to infinity

```
boot.initrd.systemd.extraConfig = ''
  DefaultDeviceTimeoutSec=infinity
'';
```
