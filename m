From: "MaxSchlueter" <MaxSchlueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-keyring: unable to create new keyring
Date: Mon, 23 May 2022 11:01:03 +0000
Message-ID: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099
X-GitHub-Login: MaxSchlueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm unable to create a new keyring in Seahorse, I get a popup window with the following message:

**Couldn't add keyring**
No such secret collection at path: /

### Steps To Reproduce
Put the following in your system's configuration:
```
services = {
  gnome.gnome-keyring.enable = true;
};

programs = {
  seahorse.enable = true;
  dconf.enable = true;
};
```
and try to create a new keyring using Seahorse.

### Expected behavior
The new keyring is created.

### Additional context
I couldn't unlock the Login keyring anymore, so I went ahead and deleted both `login.keyring` and `user.keystore` files from `~/.local/share/keyrings/` to try to create a new one that would hopefully fix my problem. The following lines show up in the journal when starting `gnome-keyring-daemon`:

```
dbus-daemon[2190]: [session uid=1000 pid=2190] Activating service name='org.gnome.keyring.SystemPrompter' requested by ':1.21' (uid=1000 pid=2206 comm="/nix/store/2hs8yxxl7gh1n94mni87kdfi7gyni0nk-gnome-" label="kernel")
org.gnome.keyring.SystemPrompter[13654]: Unable to init server: Could not connect: Connection refused
gcr-prompter[13654]: cannot open display: 
dbus-daemon[2190]: [session uid=1000 pid=2190] Activated service 'org.gnome.keyring.SystemPrompter' failed: Process org.gnome.keyring.SystemPrompter exited with stat
```

### Notify maintainers
@teams.gnome.members

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.117, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-21.11pre301044.87807e64a5e, home-manager, nixos-hardware"`
 - channels(max): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174099
