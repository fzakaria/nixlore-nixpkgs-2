From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Tue, 12 Apr 2022 14:14:20 +0000
Message-ID: <148197.c1096786133@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-1096786133
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently getting size around 0.8 G. Were you measuring some kind of FS-compressed size already?

ah yes im using zfs with zstd
i'll add `--apparent-size` to my `thesize` alias

```
$ thesize --apparent-size $(chase result)
794M	/nix/store/l4iayn81ffjlpqah1jbhim21jmqi42f5-linux-firmware-20220310
794M	total
$ thesize --apparent-size $(chase result)
306M	/nix/store/wwdrcz4w6wxl02kq7df5fqzv68nrjcba-linux-firmware-20220310
306M	total
```
