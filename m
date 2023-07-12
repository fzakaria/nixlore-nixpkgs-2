From: "nrhtr" <nrhtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishPlugins.hydro cannot find command "fish"
Date: Wed, 12 Jul 2023 10:01:08 +0000
Message-ID: <232545.c1632214148@nixpkgs.nixlore.dev>
In-Reply-To: <232545@nixpkgs.nixlore.dev>
References: <232545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232545#issuecomment-1632214148
X-GitHub-Login: nrhtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eliot00 I believe `.nix-profile` is for packages installed using `nix-env` which I don't think is what you want. I'm using fish and home-manager (+ nix-darwin) and my /etc/shells looks like this:
```
$ cat /etc/shells
# List of acceptable shells for chpass(1).
# Ftpd will not allow users to connect who are not using
# one of these shells.

/bin/bash
/bin/csh
/bin/dash
/bin/ksh
/bin/sh
/bin/tcsh
/bin/zsh

# List of shells managed by nix.
/run/current-system/sw/bin/fish
```
For some reason I can't recall, I have fish installed at the system level using `nix-darwin`, so you might want something like this instead `/etc/profiles/per-user/<your-user>/bin/fish`
