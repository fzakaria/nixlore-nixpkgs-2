From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd: startWhenNeeded doesn't work in 22.05 release
Date: Mon, 30 May 2022 13:26:31 +0000
Message-ID: <175478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175478
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

startWhenNeeded doesn't seem to work anymore.

### Steps To Reproduce

Try to enable it via:
```
services.mpd = {
  enable = true;
  startWhenNeeded = true;
};
```

### Expected behavior
`mpd.socket` should load.

### Additional context

It says that port 6600 is used, but it's not on my system (maybe socket is started together with service?):

```
~ ➜ systemctl status mpd.socket
× mpd.socket
     Loaded: loaded (/etc/systemd/system/mpd.socket; enabled; vendor preset: enabled)
    Drop-In: /nix/store/44vh91d64whpjdfz3ldfgf1c32jlzjz5-system-units/mpd.socket.d
             └─overrides.conf
     Active: failed (Result: resources)
   Triggers: ● mpd.service
     Listen: /run/mpd/socket (Stream)
             [::]:6600 (Stream)
             127.0.0.1:6600 (Stream)
         IP: 0B in, 0B out
        CPU: 822us

May 30 16:08:34 evo systemd[36692]: mpd.socket: Failed to create listening socket (127.0.0.1:6600): Address already in use
May 30 16:08:34 evo systemd[1]: mpd.socket: Failed to receive listening socket (127.0.0.1:6600): Input/output error
May 30 16:08:34 evo systemd[1]: mpd.socket: Failed to listen on sockets: Input/output error
May 30 16:08:34 evo systemd[1]: mpd.socket: Failed with result 'resources'.
May 30 16:08:34 evo systemd[1]: Failed to listen on mpd.socket.
May 30 16:08:45 evo systemd[36836]: mpd.socket: Failed to create listening socket (127.0.0.1:6600): Address already in use
May 30 16:08:45 evo systemd[1]: mpd.socket: Failed to receive listening socket (127.0.0.1:6600): Input/output error
May 30 16:08:45 evo systemd[1]: mpd.socket: Failed to listen on sockets: Input/output error
May 30 16:08:45 evo systemd[1]: mpd.socket: Failed with result 'resources'.
May 30 16:08:45 evo systemd[1]: Failed to listen on mpd.socket.
```

### Notify maintainers
@astsmtl
@ehmry
@fpletz
@tobim

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
~ ➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11.337754.cc257c49c49"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175478
