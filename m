From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Sat, 29 Aug 2020 19:30:49 +0000
Message-ID: <96479.c683332995@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683332995
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little reproducer:
```
truncate -s 1G lol
echo -n lol | cryptsetup luksFormat  lol
echo -n lol | sudo cryptsetup luksOpen --key-file - lol lol
ls -la /dev/mapper/lol
sudo cryptsetup close lol
```

On NixOS 20.03 this returns:

```
lrwxrwxrwx 1 root root 7 Aug 29 21:28 /dev/mapper/lol -> ../dm-1
```

a symlink as expected.
