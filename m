From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 11 May 2022 14:51:34 +0000
Message-ID: <136998.c1123881703@nixpkgs.nixlore.dev>
In-Reply-To: <136998@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#issuecomment-1123881703
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using `~/.local/share/jdownloader` instead of `~/.jd` is nitpickery

Perhaps.

> jdownloader practically needs autoupdate, as it breaks often
>

That's why they're providing an endpoint to get `build.json` for the latest stable version.
`build.json` contains SVN revision numbers, of which it's to modify [my update script](https://github.com/vs49688/nix-repo/blob/jdownloader/pkgs/jdownloader/update.sh) to use, then it's nixpkgs-update's problem.

> the elephant in the room is `JDClosed` in [build.xml](https://github.com/mirror/jdownloader/blob/master/build/newBuild/build.xml)
>
> ```
> 	<property name="dep.jdc" value="../JDClosed" />
> ```
>
> which is a known wontfix
>
> > "jdownloader requires closed sources"
> > -> Yes, it is true that our official build also contains closed source parts
> > Repository: JDClosed
> > -> plugin sources that are not public due to the sites looking for plugin changes to break them again and again and again.
> > of course we can provide an up2date zip of the sources or even provide access to it but we don't want those parts to be public as
> > this just will cause the plugins to break (very) fast and end up in cat/mice game.
>
> → im running jd in docker [#41321 (comment)](https://github.com/NixOS/nixpkgs/issues/41321#issuecomment-1120217437)

The continue to do so by all means. But for "casual" users like myself, who don't download from "hostile" sites very often, the open-source version is fine.
