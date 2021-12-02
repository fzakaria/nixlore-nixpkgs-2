From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Thu, 02 Dec 2021 02:44:38 +0000
Message-ID: <122420.c984241342@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-984241342
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing this patch and I can't seem to get `mapped-xattr` or `mapped-file` security models to work in MacOS. I get `Device timeout` errors for many tasks.  (Edit: this was with the `virtio-9p-device` driver)
```
~ # echo *
*

~ # mkdir testing123
/bin/sh: mkdir: Device timeout

~ # echo *
*

~ # touch testing123.txt
/bin/sh: touch: Device timeout

~ # echo *
*

~ # echo hello world > testing123.txt

~ # echo *
testing123.txt

~ # ls testing123.txt 
/bin/sh: ls: Device timeout

~ # cat testing123.txt 
/bin/sh: cat: Device timeout

~ # cat <testing123.txt 
/bin/sh: cat: Device timeout

~ # rm testing123.txt 
/bin/sh: rm: Device timeout


~ # echo testing123.txt  # I was able to tab complete the file name
testing123.txt

~ # echo *
testing123.txt
```
