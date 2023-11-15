From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.displayManager.startx.enable = true; does not work on i686 linux
Date: Wed, 15 Nov 2023 21:08:50 +0000
Message-ID: <136140.c1813264244@nixpkgs.nixlore.dev>
In-Reply-To: <136140@nixpkgs.nixlore.dev>
References: <136140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136140#issuecomment-1813264244
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose there's an issue with `dd` or `hexdump`  and the commands will have to be tried manually to show the error

```sh
if [ -r /dev/urandom ]; then
    mcookie=`dd if=/dev/urandom bs=16 count=1 2>/dev/null | hexdump -e \\"%08x\\"`
else
    mcookie=`dd if=/dev/random bs=16 count=1 2>/dev/null | hexdump -e \\"%08x\\"`
fi
                                                                                   
if test x"$mcookie" = x; then
    echo "Couldn't create cookie"
    exit 1
fi
```
