From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: init at 20200521
Date: Thu, 30 Jul 2020 19:47:01 +0000
Message-ID: <94254.c666643107@nixpkgs.nixlore.dev>
In-Reply-To: <94254@nixpkgs.nixlore.dev>
References: <94254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94254#issuecomment-666643107
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee 

The build will fail because I have some patching to do.

From the Arch user repo:
```
  sed -i "s|SUBDIRS = ../libhdhomerun src|SUBDIRS = src|g" Makefile.am
  sed -i "s|-I../../libhdhomerun|-I/usr/include/libhdhomerun|g" src/Makefile.am
  sed -i "s|-L../../libhdhomerun -lhdhomerun|-lhdhomerun|g" src/Makefile.am
```

I know it needs the library libhdhomerun and that its filename is libhdhomerun.so. I just don't know what path to put in the file src/Makefile.am (line 2 above).
