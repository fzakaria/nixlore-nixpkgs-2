From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 11 May 2022 14:14:07 +0000
Message-ID: <136998.c1123827241@nixpkgs.nixlore.dev>
In-Reply-To: <136998@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#issuecomment-1123827241
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `~/.local/share/jdownloader` instead of `~/.jd` is nitpickery

jdownloader practically needs autoupdate, as it breaks often

the elephant in the room is `JDClosed` in [build.xml](https://github.com/mirror/jdownloader/blob/master/build/newBuild/build.xml)
```xml
	<property name="dep.jdc" value="../JDClosed" />
```
which is a known wontfix

> "jdownloader requires closed sources"
> -> Yes, it is true that our official build also contains closed source parts
>
> Repository: JDClosed
> -> plugin sources that are not public due to the sites looking for plugin changes to break them again and again and again.
> of course we can provide an up2date zip of the sources or even provide access to it but we don't want those parts to be public as
> this just will cause the plugins to break (very) fast and end up in cat/mice game.

&rarr; im running jd in docker https://github.com/NixOS/nixpkgs/issues/41321#issuecomment-1120217437
