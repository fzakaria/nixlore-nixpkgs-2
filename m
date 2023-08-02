From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncoid can't resolve avahi hostname if RootDirectory is set on systemd unit
Date: Wed, 02 Aug 2023 17:05:18 +0000
Message-ID: <246821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246821
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi.

I've setup a simple in-home backup solution using syncoid to sync datasets over wifi between my laptop and raspberry pi with external ssd. I've used a fixed ip address to establish connection between laptop and raspberry, but recently I moved to another place where I don't have access to a router admin panel and therefore I can't set a fixed ip to my raspberry. So I configured Avahi on my raspberry and laptop, and it allowed me to use url instead of ip while connecting to my raspberry from laptop (ping, ssh, etc works).
However, when I changed configuration of syncoid module to use this url (raspberry4.local) it refused to work, even though it works perfectly when I used a current ip of raspberry in its place.
The error looked like this:
```console
авг 03 01:30:54 lenovo-nixos syncoid[2537119]: ssh: Could not resolve hostname raspberry4.local: Device or resource busy
авг 03 01:30:54 lenovo-nixos syncoid[2537121]: ssh: Could not resolve hostname raspberry4.local: Device or resource busy
авг 03 01:30:54 lenovo-nixos syncoid[2537102]: CRITICAL ERROR: ssh connection echo test failed for berry@raspberry4.local with exit code 255 at /nix/store/s71k9hy54qq4xgjkx6w7rcgkf6b8yq3n-sanoid-2.1.0/bin/.syncoid-wrapped line 1498.
```
I tested the same syncoid command, used by nixos module, on a hand-made systemd unit and it worked. That led me to a conclusion that something is wrong with service config provided by module, and by trial and error I was able to figure it out.
It turns out that option [RootDirectory = "/run/syncoid/${escapeUnitName name}";](https://github.com/NixOS/nixpkgs/blob/9e1960bc196baf6881340d53dccb203a951745a2/nixos/modules/services/backup/syncoid.nix#L386 ) breaks things for me. If I remove it, everything works perfectly. I have no idea how this option might affect resolving mDNS names through avahi, but it's what i'm seeing.

### Steps To Reproduce
Here is my config of syncoid module:
```nix
  services.syncoid = {
    enable = true;
    commonArgs = [ "--no-sync-snap" "--no-privilege-elevation" ];
    sshKey = "/var/lib/syncoid/berry";
    interval = "*-*-* *:15:00";
    commands = {
      home = {
        target = "berry@raspberry4.local:data_pool/backups/lenovo/home";
        #target = "berry@192.168.1.36:data_pool/backups/lenovo/home";
        source = "rpool/nixos/home";
        sendOptions = "w";
        recursive = true;
      };
    };
  };

```
### Notify maintainers
@lopsided98  @ju1m

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.1471.b72aa95f7f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246821
