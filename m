From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Thu, 04 Aug 2022 11:33:34 +0000
Message-ID: <185085.c1205134330@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1205134330
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt `fstab` is just a file that `systemd-fstab-generator` uses to make mount units just like this one. We'd get an identical unit out of having

```
  fileSystems."/run/initramfs" = {
    device = "tmpfs"
    fsType = "tmpfs"
    options = ["noauto"];
  };
```

`noauto` just tells it not to add a `Requires` relationship from `local-fs.target`, so that it doesn't become part of the boot chain. We get the same effect with a manual unit by just leaving out any such dependencies.
