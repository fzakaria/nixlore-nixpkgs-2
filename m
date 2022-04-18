From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphical-session.target doesn't always start when running wayland sessions
Date: Mon, 18 Apr 2022 01:24:13 +0000
Message-ID: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The graphical-session.target systemd user target doesn't seem to get started when running a session from a display manager (in my case GDM), if that session is wayland based. Looks like the reason is that this is usually started from the [xsession wrapper script](https://github.com/NixOS/nixpkgs/blob/fd609f92336b4c1677697b09202cfc1439f35aec/nixos/modules/services/x11/display-managers/default.nix#L90), which obviously doesn't play a role in wayland sessions.

### Steps To Reproduce
Steps to reproduce the behavior:
Easiest way to reproduce might be enable GDM and Sway and start a session. Then just confirm with `systemctl --user status graphical-session.target`.

### Expected behavior
Should work the same way as in an X session, that is `graphical-session.target` is started on a new session and stopped on session exit, allow user units which are wanted by the graphical-session to also start and stop as expected on session starts and restarts.

### Additional Context
At least according to the [docs for GDM](https://help.gnome.org/admin/gdm/stable/configuration.html.en), there are PreSession and PostSession script facilities which sound like they might be just what we need. It would be much better, however, to able to implement this in a display manager agnostic way. Still, if we have to implement it as a GDM only feature initially, that's much better than nothing imho.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169143
