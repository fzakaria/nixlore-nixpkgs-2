From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Underscores in `networking.hostName` leads to `nixos-rebuild switch` breaking X11 session
Date: Wed, 22 Sep 2021 15:37:39 +0000
Message-ID: <138962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138962
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Nearly every time I ran `nixos-rebuild switch`, my X11 session would stop working until I restarted. Some applications that were still open would still run, whereas others would stop working and I would be unable to launch any new applications.

When I try to launch any new applications, some variant of the following message (sometimes it would mention `:0` specifically):

```plaintext
Invalid MIT-MAGIC-COOKIE-1 keyUnable to init server: Could not connect: Connection refused
option parsing failed: Cannot open display: 
```

Which made me think of the `.Xauthority` file, but I didn't know how to read it and forgot about it. Months later, I finally decided to attempt to debug this issue and I stumbled upon the following command:

```
$ xauth list
bad_hostname/unix:0  MIT-MAGIC-COOKIE-1
badhostname/unix:0  MIT-MAGIC-COOKIE-1
```

This made me realize that the `nixos-rebuild switch` was causing my hostname to change and thus breaking my X11.

```
$ hostnamectl
   Static hostname: badhostname
Transient hostname: bad_hostname
         Icon name: computer-desktop
```

Compared to after a reboot:

```
   Static hostname: badhostname
         Icon name: computer-desktop
```

I've applied the simple fix of changing my hostname to `bad-hostname` :slightly_smiling_face:

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `networking.hostName = "bad_hostname";` in `/etc/nixos/configuration.nix`
1. `sudo nixos-rebuild switch`
1. Observe `Transient hostname` when running `hostnamectl`
1. Attempt to run any X11 programs
1. Observe no `Transient hostname` after restarting

### Expected behavior

Skip the transient hostname and go straight to one without an underscore possibly? Or some kind of warning that my hostname was gonna change on `nixos-rebuild switch` and could break things.

### Notify maintainers
@0x4A6F @primeos @grahamc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138962
