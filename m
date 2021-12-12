From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use pipewire/jack with libvirtd
Date: Sun, 12 Dec 2021 07:20:42 +0000
Message-ID: <149862.c991847406@nixpkgs.nixlore.dev>
In-Reply-To: <149862@nixpkgs.nixlore.dev>
References: <149862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149862#issuecomment-991847406
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using LD_LIBRARY_PATH with:
```xml
<qemu:commandline>
   <qemu:env name='MY_VAR' value='my_value'/>
</qemu:commandline>
```
The AUR package just changes `/etc/ld.so.conf` so maybe possible to modify that with an override of some sort.
