From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Sun, 24 Oct 2021 13:26:48 +0000
Message-ID: <139657.c950325378@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-950325378
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this PR and it works almost fine on X11 and no critical issues on wayland. Here are some issues I met,
1. Both analog and digital clock widgets are broken under wayland, as mentioned in https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-945215533. But on X11, they are fine.
2. Cannot use systemd boot anymore by setting `systemdBoot=true` or the option `runUsingSystemd` implemented in #117102 . It work before this PR for both X11 and wayland, but after this PR, neither of them works. You can check that plasma systemd user units are not even started and `plasmashell` is running out of control of systemd.
3. The [wayland crash issue I mentioned](https://bugs.kde.org/show_bug.cgi?id=438839) is still not resolved after the patch applied. This is an upstream bug and I already reported it in that bug tracking thread.

Note that (2) can be the cause of (1) since @mohe2015 in https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-948531832 reported that without `systemdBoot`, clock widget is also broken under wayland on current plasma 5.22.0
