From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNDC does not work for bind+dhcpd setups on NixOS 22.05
Date: Sat, 04 Jun 2022 17:52:30 +0000
Message-ID: <175624.c1146658968@nixpkgs.nixlore.dev>
In-Reply-To: <175624@nixpkgs.nixlore.dev>
References: <175624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175624#issuecomment-1146658968
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `services.systemd.dhcpd6.bindReadOnlyPaths = [ "/etc/bind/rndc.key" ];`

Yes. I was hoping this would be enough, but it looks like BindReadOnlyPaths preserves the file permissions of the source file.

https://github.com/NixOS/nixpkgs/pull/176274

All this does is expose rndc.key as a read-only bind mount with the same file permissions as before. the bind user will not have access to it.

```
[root@router:~]# nsenter --target $(pidof dhcpd4) --mount /bin/sh
sh-5.1# echo "" >> /etc/bind/rndc.key
sh: /etc/bind/rndc.key: Read-only file system
sh-5.1# ls -l /etc/bind/rndc.key
-rw------- 1 named root 100 Jun 4 17:29 /etc/bind/rndc.key
```

We'll need to find another way to make this work. Ideally, something that doesn't involve changing the permissions of the file itself.

EDIT: adding "CAP_DAC_READ_SEARCH" as you suggested will work, but this will also give bind unrestricted read access to everything.
