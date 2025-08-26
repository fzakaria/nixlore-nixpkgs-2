From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Tue, 26 Aug 2025 21:28:38 +0000
Message-ID: <250003.c3225792509@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3225792509
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ElvishJerricco , that works for my ZFS root!

```
boot.initrd.systemd.services.zfs-import-rpool = {
  after = [ "cryptsetup.target" ];
  wants = [ "cryptsetup.target" ];
};
```
