From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gnome3: enable debug mode
Date: Tue, 14 Jul 2020 09:43:23 +0000
Message-ID: <93089.c658083484@nixpkgs.nixlore.dev>
In-Reply-To: <93089@nixpkgs.nixlore.dev>
References: <93089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93089#issuecomment-658083484
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the recent failures might be interesting to look at

```
Open Gnome Terminal
machine: must succeed: su - alice -c 'DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus gnome-terminal'
machine # [   58.855004] su[1280]: pam_unix(su:session): session closed for user alice
machine # [   58.861547] .gnome-shell-ca[984]: e_cal_client_set_default_timezone: assertion 'zone != NULL' failed
machine # [   58.963999] su[1319]: Successful su for alice by root
machine # [   58.984921] su[1319]: pam_unix(su:session): session opened for user alice by (uid=0)
machine # No protocol specified
machine # # Failed to parse arguments: Cannot open display:
machine # [   59.548724] su[1319]: pam_unix(su:session): session closed for user alice
machine: output: 
Test "Open Gnome Terminal" failed with error: "command `su - alice -c 'DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus gnome-terminal'` failed (exit code 1)"
error: 
```

`Cannot open display`. Does `DISPLAY` need to be set in the command?
Diff these environments as it's intentional
https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gnome3-xorg.nix#L30
https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gnome3.nix#L29

The real way to make this better is for the python testing driver to have capability to do these things like:
- start a graphical program
- assert the program is started on the screen
- dbus api stuff plz
