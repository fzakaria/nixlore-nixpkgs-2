From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver is sometimes missing
Date: Wed, 11 May 2022 19:23:49 +0000
Message-ID: <172579.c1124202707@nixpkgs.nixlore.dev>
In-Reply-To: <172579@nixpkgs.nixlore.dev>
References: <172579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172579#issuecomment-1124202707
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds to me like a missing dependency between systemd units.

`/run/opengl-driver` should be created by `systemd-tmpfiles-setup.service`. I get confused by systemd's dependency mechanisms pretty often, but I think `systemctl list-dependencies --before systemd-tmpfiles-setup.service` is the right one to look at. I believe your compositors need to show up in that list.

Since `sysinit.target` is ordered after tmpfiles, my current guess is that your compositors have `DefaultDependencies=no` in their systemd units, or are being started by a display manager with that setting. But that would be surprising, since there aren't any NixOS modules with that setting aside from basic things like filesystems or networking.
