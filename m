From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Mon, 15 Aug 2022 13:51:04 +0000
Message-ID: <185987.c1215037441@nixpkgs.nixlore.dev>
In-Reply-To: <185987@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#issuecomment-1215037441
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kira-bruneau This behavior is to mirror the behavior on:
> 
>     * Ubuntu: https://help.ubuntu.com/community/EnvironmentVariables#A.2BAH4-.2F.profile
> 
>     * SDDM: https://github.com/sddm/sddm/blob/develop/data/scripts/Xsession
> 
>     * Gentoo: https://github.com/gentoo/gentoo-portage-rsync-mirror/blob/master/x11-misc/slim/files/Xsession-r3#L14
> 
>     * GDM: https://gitlab.gnome.org/GNOME/gdm/-/blob/main/data/Xsession.in#L38
> 
> 
> nixOS xsession wrapper doesn't and is the odd one out here.

Oh yep, I definitely think we should mirror the _behaviour_ (this PR is a great idea :heart:), but I think we can do better than other OSs. It looks like adding this to `/etc/profile` would be a more general solution:
- `~/.profile` is sh-specific & bash is the only sh-compatible shell in NixOS (zsh uses `~/.zprofile`, fish uses `~/.config/fish`)
- `xsessionWrapper` uses bash & sources `/etc/profile`, so if we source `~/.profile` in `/etc/profile` instead, it will be indirectly sourced in `xsessionWrapper`
- Adding it to `/etc/profile` will also fix loading `~/.profile` in a TTY session, where just adding it to `xsessionWrapper` wouldn't
