From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 06 Oct 2023 18:00:07 +0000
Message-ID: <216245.c1751197157@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1751197157
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it installed now, but odd... the desktop icon still isn't opening. I'm looking at `journalctl` and I see the program fails to open due to a permission denied error
```
Oct 06 12:56:53 yoganova polkit-kde-authentication-agent-1[1934]: Finish obtain authorization: true
Oct 06 12:56:53 yoganova pkexec[487511]: pam_unix(polkit-1:session): session opened for user root(uid=0) by (uid=1000)
Oct 06 12:56:53 yoganova pkexec[487511]: novaviper: Executing command [USER=root] [TTY=unknown] [CWD=/home/novaviper] [COMMAND=/nix/store/3bwkyl65vr1i7n5an39lz5ghjw300iiq-howdy-unstable-2023-09-14/lib/howdy-gtk/init.py]
Oct 06 12:56:53 yoganova plasmashell[487511]: Error executing /nix/store/3bwkyl65vr1i7n5an39lz5ghjw300iiq-howdy-unstable-2023-09-14/lib/howdy-gtk/init.py: Permission denied
Oct 06 12:56:53 yoganova plasmashell[183352]: kf.kio.gui: "<html>The command <tt></tt> could not be found.</html>"
```
I haven't a clue what could be causing the issue, I authenticated the program correctly and it opens just fine when I run `sudo howdy-gtk` on the temrinal. Another oddity is if I run the desktop file directly in terminal, it also throws out a permission denied error.
