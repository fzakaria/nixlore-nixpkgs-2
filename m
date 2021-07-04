From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xprofile is being sourced twice
Date: Sun, 04 Jul 2021 02:19:22 +0000
Message-ID: <119513.c873501715@nixpkgs.nixlore.dev>
In-Reply-To: <119513@nixpkgs.nixlore.dev>
References: <119513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119513#issuecomment-873501715
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding similar logging code to the xsessionWrapper results in exactly the same thing as adding the logging code to the .xprofile (because the wrapper sources the .xprofile). For the record on my machine with lightdm it produces this:
```
$0=/nix/store/f6fpnylihz63k7nsfp7xpwv35bib67xj-xsession-wrapper
UID          PID    PPID  C STIME TTY          TIME CMD
root       13312   13251  0 21:14 ?        00:00:00 lightdm --session-child 12 19
sage       13321   13312  0 21:14 ?        00:00:00 /nix/store/kxj6cblcsd1qcbbxlmbswwrn89zcmgd6-bash-4.4-p23/bin/bash /nix/store/f6fpnylihz63k7nsfp7xpwv35bib67xj-xsession-wrapper /nix/store/9mqvbr2fkxqkbpiqdk5zb243cpljhkk0-xsession
1625364847
$0=/nix/store/f6fpnylihz63k7nsfp7xpwv35bib67xj-xsession-wrapper
UID          PID    PPID  C STIME TTY          TIME CMD
root       13312   13251  0 21:14 ?        00:00:00 lightdm --session-child 12 19
sage       13321   13312  0 21:14 ?        00:00:00 /nix/store/kxj6cblcsd1qcbbxlmbswwrn89zcmgd6-bash-4.4-p23/bin/bash /nix/store/f6fpnylihz63k7nsfp7xpwv35bib67xj-xsession-wrapper /nix/store/9mqvbr2fkxqkbpiqdk5zb243cpljhkk0-xsession
```
