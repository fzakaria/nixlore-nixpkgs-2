From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some (all?) GTK applications make ~10k openat(...) syscalls for icons on startup
Date: Fri, 23 Jul 2021 22:01:43 +0000
Message-ID: <131159.c885935304@nixpkgs.nixlore.dev>
In-Reply-To: <131159@nixpkgs.nixlore.dev>
References: <131159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131159#issuecomment-885935304
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably this is related to the big list of paths in the environment variable `$XDG_DATA_DIRS`, which is used by Gtk to look for icons.

To investigate I have modified a copy of the shell script `numberstation` (which runs the binary `.numberstation-wrapped`) in order to show `$XDG_DATA_DIRS`. The line below was added just before calling the binary:

```
echo $XDG_DATA_DIRS | tr : '\n' | wc -l
```
It shows 38 lines on my system:
```
/nix/store/lrfmi7hmqi0dnjz6cyhzwqc731frzj5m-numberstation-0.4.0/share
/nix/store/yw1h6qfj5s1wnpbpkv1akcawm6y09pfd-gsettings-desktop-schemas-40.0/share/gsettings-schemas/gsettings-desktop-schemas-40.0
/nix/store/8zy7pz7c1f5f14asy77i571cd5zr3if9-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27
/nix/store/hicfsj7pp72fc96vp1mqjb0qjzf8fiik-patchelf-0.12/share
/nix/store/m6v879cck5953v8s784wbf88c71mhsxs-gnome-terminal-3.40.1/share
/nix/store/8zy7pz7c1f5f14asy77i571cd5zr3if9-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27
/nix/store/yw1h6qfj5s1wnpbpkv1akcawm6y09pfd-gsettings-desktop-schemas-40.0/share/gsettings-schemas/gsettings-desktop-schemas-40.0
/nix/store/kzqj8j2gsb81fmrznwhly1656cb24yiy-nautilus-40.1/share/gsettings-schemas/nautilus-40.1
/nix/store/m6v879cck5953v8s784wbf88c71mhsxs-gnome-terminal-3.40.1/share/gsettings-schemas/gnome-terminal-3.40.1
/nix/store/8q8l7p89xwyr6xk57d0jibl4srvfv7iq-gnome-settings-daemon-40.0.1/share
/nix/store/8zy7pz7c1f5f14asy77i571cd5zr3if9-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27
/nix/store/yw1h6qfj5s1wnpbpkv1akcawm6y09pfd-gsettings-desktop-schemas-40.0/share/gsettings-schemas/gsettings-desktop-schemas-40.0
/nix/store/n2nbnxlcq75qin73hqpv4n9gq9jzh97y-libgnomekbd-3.26.1/share/gsettings-schemas/libgnomekbd-3.26.1
/nix/store/3f6wbpbihwng5bc47bla1j92bm1niqri-colord-1.4.5/share/gsettings-schemas/colord-1.4.5
/nix/store/pynfarc7pil8r641vic0sz1cwr2q9db1-libgweather-40.0/share/gsettings-schemas/libgweather-40.0
/nix/store/jnq7iwnpnzdzvq603j28cva77wpm76iw-gcr-3.40.0/share/gsettings-schemas/gcr-3.40.0
/nix/store/8q8l7p89xwyr6xk57d0jibl4srvfv7iq-gnome-settings-daemon-40.0.1/share/gsettings-schemas/gnome-settings-daemon-40.0.1
/nix/store/xv3jb1wy3fjs6k1mnsrrl6ns6lyfxk1q-gnome-mimeapps/share
/nix/store/2jq523pz414nmxk19x2fik7l3b22f2ra-desktops/share
/home/romildo/.nix-profile/share
/etc/profiles/per-user/romildo/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/wrwqfhkkqhwfxdwxbkjp24kx6326rgh3-telepathy-logger-0.8.2/share/gsettings-schemas/telepathy-logger-0.8.2
/nix/store/6d3b828fasmwyhb6gbrx1adl34hm9kw2-gnome-shell-40.3/share/gsettings-schemas/gnome-shell-40.3
/nix/store/zj2lyfjmgzp99590qzrsbqjj6fkk8ny2-gnome-shell-extensions-40.3/share/gsettings-schemas/gnome-shell-extensions-40.3
/nix/store/2b0k9rca1635dh4f9rq4d8k4piarkvqp-gnome-session-40.1.1/share
/nix/store/yw1h6qfj5s1wnpbpkv1akcawm6y09pfd-gsettings-desktop-schemas-40.0/share/gsettings-schemas/gsettings-desktop-schemas-40.0
/nix/store/8zy7pz7c1f5f14asy77i571cd5zr3if9-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27
/nix/store/8q8l7p89xwyr6xk57d0jibl4srvfv7iq-gnome-settings-daemon-40.0.1/share/gsettings-schemas/gnome-settings-daemon-40.0.1
/nix/store/2b0k9rca1635dh4f9rq4d8k4piarkvqp-gnome-session-40.1.1/share/gsettings-schemas/gnome-session-40.1.1
/nix/store/6d3b828fasmwyhb6gbrx1adl34hm9kw2-gnome-shell-40.3/share
/nix/store/2b0k9rca1635dh4f9rq4d8k4piarkvqp-gnome-session-40.1.1/share
/nix/store/yw1h6qfj5s1wnpbpkv1akcawm6y09pfd-gsettings-desktop-schemas-40.0/share/gsettings-schemas/gsettings-desktop-schemas-40.0
/nix/store/8zy7pz7c1f5f14asy77i571cd5zr3if9-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27
/nix/store/8q8l7p89xwyr6xk57d0jibl4srvfv7iq-gnome-settings-daemon-40.0.1/share/gsettings-schemas/gnome-settings-daemon-40.0.1
/nix/store/2b0k9rca1635dh4f9rq4d8k4piarkvqp-gnome-session-40.1.1/share/gsettings-schemas/gnome-session-40.1.1
/nix/store/6d3b828fasmwyhb6gbrx1adl34hm9kw2-gnome-shell-40.3/share
```
Probably the binary looks for icons on all of these directories, giving a high number of `openat` calls, as reported.
