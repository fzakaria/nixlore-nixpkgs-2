From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch discord from rofi
Date: Sun, 30 May 2021 14:49:32 +0000
Message-ID: <124965.c851012073@nixpkgs.nixlore.dev>
In-Reply-To: <124965@nixpkgs.nixlore.dev>
References: <124965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124965#issuecomment-851012073
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your discord seems to be missing libpng, could you give the output of this command : 
```shell_session
$ ldd "$(readlink -f $(which Discord)|rev|cut -d/ -f2-|rev)/.Discord-wrapped"
```

We should also verify that this file is indeed a png file : 
```shell_session
$ file /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png
```
