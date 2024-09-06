From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Fri, 06 Sep 2024 20:08:44 +0000
Message-ID: <155044.c2334738931@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-2334738931
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting an error trying to use `fonts.fontDir.enable = true;`.
```nix
$ xset fp+ /run/current-system/sw/share/X11/fonts/
xset:  bad font path element (#3), possible causes are:
    Directory does not exist or has wrong permissions
    Directory missing fonts.dir
    Incorrect font server address or syntax
```
If I copy the content of that directory to a directory in my home it works. The symlinks may trigger a different interpretation of the directory content,  see [Xorg manual](https://www.x.org/releases/X11R7.7/doc/xorg-docs/fonts/fonts.html).

In any case it looks like `Xwayland` font path can be configured through an argument. See `Xwayland -help`.
