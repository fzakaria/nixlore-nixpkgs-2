From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: fix build
Date: Wed, 30 Mar 2022 01:26:31 +0000
Message-ID: <166320.c1082522495@nixpkgs.nixlore.dev>
In-Reply-To: <166320@nixpkgs.nixlore.dev>
References: <166320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166320#issuecomment-1082522495
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested this yet, will shortly.

> This fix seems to be working only for the version of Clion 2021.3.3 in the newer version 2021.3.4 it works just fine and this fix breaks. I am guessing that Clion maybe even accidentally renamed the folder for one version, but updating the newest version of Clion fixed this for me

I'm not sure what's happening here, but this doesn't seem the case. I just checked the tarballs for both versions and they each have a `clion-$VERSION` folder at their root. And there's almost no difference in the list of files that would cause this:
```
$ diff <(tar --list -f /nix/store/fsc1jbchd0r4dpbwsflpxxv11yxdb4sz-CLion-2021.3.3.tar.gz | sed 's/^clion-2021\.3\.3//g' | sort) <(tar --list -f ~/Downloads/CLion-2021.3.4.tar.gz | sed 's/^clion-2021\.3\.4//g' | sort)
7493c7493
< /jbr/lib/security/blacklisted.certs
---
> /jbr/lib/security/blocked.certs
7516c7516
< /lib/build-marker-CL-213.6777.58
---
> /lib/build-marker-CL-213.7172.20
8296d8295
< /plugins/python-ce/helpers/py2only/roman.py
```
