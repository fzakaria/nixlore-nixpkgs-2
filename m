From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Mon, 05 Apr 2021 19:16:20 +0000
Message-ID: <115310.c813587704@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-813587704
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the issue in https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-805840600  because I had a leftover grub on the other drive that was not being updated. I fixed it with
```patch
     loader.grub = {
       enable = true;
       version = 2;
-      device = "/dev/sda";
+      # Make sure it is updated on both drives to avoid an issue where a leftover grub is
+      # not updated. https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-805840600
+      devices = [ "/dev/sda" "/dev/sdb" ];
     };
```

Also Hetzner users note that with the KVM, you can send Ctrl-Alt-Delete to go into the BIOS and use the boot menu (not the default boot setting) to temporarily boot it from the second drive with the correct grub.
