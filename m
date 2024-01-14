From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Sun, 14 Jan 2024 21:32:11 +0000
Message-ID: <187620.c1891078183@nixpkgs.nixlore.dev>
In-Reply-To: <187620@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#issuecomment-1891078183
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is stale, but a cleaner approach might be taking the route [gnome-session does for Wayland sessions](https://gitlab.gnome.org/GNOME/gnome-session/-/commit/7e307f8ddb91db5d4051c4c792519a660ba67f35):
```sh
  if [ "$1" != '-l' ]; then
    exec bash -c "exec -l '$SHELL' -c '$0 -l $*'"
  else
```
Effectively, `gnome-session` calls the user’s shell and lets it handle arbitrarily complex login shell initialization before having the SHELL call `gnome-session` again, this time as a child of the initialized login shell. 

## Demystification
1. When the `gnome-session` script executes, it checks if it was executed with `-l`. If not, it has to source the user’s login shell environment.
2. The outer double quotes mean variables should be expanded in the string. Since `gnome-session` is executed as the user logging in, `$SHELL` expands to their shell. Let’s call it `mysh` here. `$0` expands to however `gnome-session` was executed. Maybe a symlink or an absolute path, but let’s say it’s just `gnome-session`. `$*` expands to the rest of the arguments to `gnome-session`, separated by spaces. Let’s say it was called with no arguments.
3. `gnome-session` replaces itself with Bash via the first `exec`.
4. Bash’s argv is [`bash`, `-c`, `exec -l 'mysh' -c 'gnome-session -l'`]
5. To start a login shell, the shell should be executed with a dash prepended to its name. Bash’s `exec` builtin has an `-l` option that takes care of this. Login shells are not standardized by POSIX, but the hyphen is a widely implemented convention. Bash replaces itself with `mysh` via `exec`.
6. `mysh`’s argv is [`-mysh`, `-c`, `gnome-session -l`].
7. The user’s shell, in this case `mysh`, may detect that its first argument begins with `-` and does whatever tasks it defines for login shell initialization. Typically, this is sourcing files like `/etc/profile` which set up the environment.
8. `mysh` executes `gnome-session`.
9. `gnome-session`’s first argument is `-l`, so it doesn’t do this whole process again. It has the user’s login shell environment.

I use GNOME Wayland, so this already works on my machine, and I don’t have time to test it with desktop environments I don’t use, but maybe this will be useful to someone trying to improve the situation.

Arguably, the world should be moving away from complex login shell initialization in favor of solutions like [environment.d](https://www.freedesktop.org/software/systemd/man/latest/environment.d.html). In fact, GNOME Wayland [initially intended to do this](https://bugzilla.gnome.org/show_bug.cgi?id=736660#c82), but had to backtrack because they didn’t want to break user’s configurations. In the meantime, since GNOME is still sourcing the login shell environment, it probably makes sense for NixOS to try to do the same for other desktops as well.
