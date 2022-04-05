From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve: Blackmagic Mini Panel hardware support not working
Date: Tue, 05 Apr 2022 19:07:13 +0000
Message-ID: <167389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167389
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Blackmagic Mini Panel hardware device is not working with the davinci-resolve in nixpkgs.

I am troubleshooting this myself but I create this issue for sharing and visibility.

### Steps To Reproduce

Method A:

1. Connect the panel via USB and enable in `DaVinci Resolve -> Preferences -> Control Panels`.
2. Restart DaVinci Resolve.
3. Panel does not connect to resolve and log contains the error below:

```
$ cat ~/.local/share/DaVinciResolve/logs/panel.log
opened log file
Opening communication to resolve..
Failed to create listener
Unsupported DaVinci Panel API Version (0.0), please update
Resolve discovery
Resolve discovery
```

Method B:

1. Connect the panel via Ethernet and enable in `DaVinci Resolve -> Preferences -> Control Panels`.
2. Restart DaVinci Resolve.
3. Panel does not connect and log contains a similar (but not identical) message:

```
$ cat ~/.local/share/DaVinciResolve/logs/panel.log
opened log file
Opening communication to resolve..
Failed to create listener
Unsupported DaVinci Panel API Version (0.0), please update
```

In both cases the display on the panel says "No Connection to DaVinci Resolve: Please go to DaVinci Resolve Preferences menu to select this panel." (This is the same behavior as powering on the panel with DaVinci Resolve is not running anywhere.)

### Expected behavior

The panel should connect either via USB or via Ethernet.

### Screenshots

![Screenshot from 2022-04-05 21-04-50](https://user-images.githubusercontent.com/13791/161830632-1ce373cd-375b-45bd-87fb-175e34d3cb8d.png)

### Additional context

The same panel works out of the box with Resolve on macOS.

### Notify maintainers

@jshcmpbll

### Metadata

```
[luke@snowy:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.15, NixOS, 22.05 (Quokka), 22.05.git.19d4f7dc485`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/home/luke/git/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167389
