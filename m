From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run the service fusion-inventory
Date: Fri, 21 Jan 2022 21:44:58 +0000
Message-ID: <156100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156100
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to start the service fusionInventory but it fails with the same error as https://github.com/fusioninventory/fusioninventory-agent/issues/451 , running the system command in a terminal also trigger the issue.

### Steps To Reproduce
Steps to reproduce the behavior:

part in /etc/nixos/configuration.nix, this is the minimum to have fusioNInventory to start, the server doesn't need to be real, it fails before trying that. I have a real setup that also fail with the same error, I tried this one to be sure it's reproducible by everyone.
```
  services.fusionInventory = {
      enable = true;
      servers = [ "https://localhost/" ];
  };
  users.users.fusion-inventory.group = "fusion-inventory";
  users.groups.fusion-inventory = {};
```

```
× fusion-inventory.service - Fusion Inventory Agent
     Loaded: loaded (/etc/systemd/system/fusion-inventory.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Fri 2022-01-21 22:36:00 CET; 40ms ago
    Process: 46962 ExecStart=/nix/store/mwmamrfsk04vhkd7xr96vb09pkqdh1br-perl5.34.0-FusionInventory-Agent-2.6/bin/fusioninventory-agent --conf-file=/nix/store/f21c5ml3jzlgp49g799bvwxg7dl6vln6-fusion_inventory.conf --daemon --no-fork (code=exited, status=1/FAILURE)
   Main PID: 46962 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 225ms

janv. 21 22:35:59 t470 systemd[1]: Started Fusion Inventory Agent.
janv. 21 22:36:00 t470 fusioninventory-agent[46962]: [info] FusionInventory Agent starting
janv. 21 22:36:00 t470 fusioninventory-agent[46962]: [info] [http server] HTTPD service started on port 62354
janv. 21 22:36:00 t470 fusioninventory-agent[46962]: Execution failure:.
janv. 21 22:36:00 t470 fusioninventory-agent[46962]: neither command, file or string parameter given at /nix/store/mwmamrfsk04vhkd7xr96vb09pkqdh1br-perl5.34.0-FusionInventory-Agent-2.6/lib/FusionInventory/Agent/Tools.pm line 355.
janv. 21 22:36:00 t470 systemd[1]: fusion-inventory.service: Main process exited, code=exited, status=1/FAILURE
janv. 21 22:36:00 t470 systemd[1]: fusion-inventory.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

note that this command line without `--daemon` works:

- `/nix/store/mwmamrfsk04vhkd7xr96vb09pkqdh1br-perl5.34.0-FusionInventory-Agent-2.6/bin/fusioninventory-agent --conf-file=/nix/store/f21c5ml3jzlgp49g799bvwxg7dl6vln6-fusion_inventory.conf --no-fork `

### Expected behavior

the service is running fine

### Notify maintainers

@phile314 

### Metadata

```console
solene@t470 ~/d/nixpkgs (master)> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'http://10.42.42.150'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156100
