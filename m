From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine (with mingw support)
Date: Mon, 09 Nov 2020 14:06:11 +0000
Message-ID: <103102.c724034318@nixpkgs.nixlore.dev>
In-Reply-To: <103102@nixpkgs.nixlore.dev>
References: <103102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103102#issuecomment-724034318
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I will say, however, is that this is OFF by default in most distros 

I think Arch builds wine with mingw: https://github.com/archlinux/svntogit-community/blob/packages/wine-staging/trunk/PKGBUILD#L52 (`mingw-w64-gcc`)

In official wine repos for fedora (https://dl.winehq.org/wine-builds/fedora/33/x86_64/) there are lines:
```
BuildRequires:  mingw32-gcc
BuildRequires:  mingw64-gcc
```
and for Ubuntu (https://dl.winehq.org/wine-builds/ubuntu/dists/bionic/main/source/wine-staging_5.21~bionic.dsc), there is mingw-w64 in `Build-Depends`.

So, if it doesn't increase closure size by too much, I'd say it's a good idea to enable it by default.
