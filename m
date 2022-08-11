From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Thu, 11 Aug 2022 01:36:55 +0000
Message-ID: <185987.c1211466807@nixpkgs.nixlore.dev>
In-Reply-To: <185987@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#issuecomment-1211466807
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the `xsessionWrapper` is the best place to put this. `$HOME/.profile` is normally sourced by `bash`, the problem is that if `/etc/profile` exists, it won't source `$HOME/.profile`.

See https://www.gnu.org/software/bash/manual/html_node/Bash-Startup-Files.html.

Maybe instead we could add
```
        if test -f ~/.profile; then
            . ~/.profile
        fi
```
to https://github.com/NixOS/nixpkgs/blob/c603c4d8d261aa2ae91f5be6dcab91c5f4bf053c/nixos/modules/programs/bash/bash.nix#L146-L169

Also, maybe to mirror the default behaviour, we could also only try to run this if `/etc/profile.local` doesn't exist?
