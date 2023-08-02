From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PM2 not a startup process
Date: Wed, 02 Aug 2023 15:37:17 +0000
Message-ID: <246807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246807
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `pm2 startup` it will attempt to create it as a startup service as that wasn't done in the setup step.
```
Command list
[ 'systemctl enable pm2-root' ]
[PM2] Writing init configuration in /etc/systemd/system/pm2-root.service
Error:

[PM2][ERROR] Failure when trying to write startup script
EROFS: read-only file system, open '/etc/systemd/system/pm2-root.service'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pm2 nodejs package
2. run any pm2 script and save the state of the script
3. reboot, you will loose everything as `pm2 startup` script wasn't run during setup.

### Expected behavior
PM2 should be a startup daemon run by systemd.

### Additional context
pm2 startup is a setup script, so it needs to run as as part of package install.

### Notify maintainers

@jeremyschlatter, @jtojnar, @pingpwned

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.49-linuxkit-pr`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
```console
[user@system:~]$ nix-shell -p nodePackages."pm2" --run "pm2 startup" 
```
```
[PM2][ERROR] Init system not found
/nix/store/kp4jprgxfkr2byxnav6didr8lmypvj65-pm2-5.3.0/lib/node_modules/pm2/lib/API/Startup.js:209
      throw new Error('Init system not found');
      ^

Error: Init system not found
    at CLI.startup (/nix/store/kp4jprgxfkr2byxnav6didr8lmypvj65-pm2-5.3.0/lib/node_modules/pm2/lib/API/Startup.js:209:13)
    at Command.<anonymous> (/nix/store/kp4jprgxfkr2byxnav6didr8lmypvj65-pm2-5.3.0/lib/node_modules/pm2/lib/binaries/CLI.js:707:9)
    at Command.listener (/nix/store/kp4jprgxfkr2byxnav6didr8lmypvj65-pm2-5.3.0/lib/node_modules/pm2/node_modules/commander/index.js:315:8)
    at Command.emit (node:events:513:28)
    at Command.parseArgs (/nix/store/kp4jprgxfkr2byxnav6didr8lmypvj65-pm2-5.3.0/lib/node_modules/pm2/node_modules/commander/index.js:651:12)
    at Command.parse (/nix/store/kp4jprgxfkr2byxnav6didr8lmypvj65-pm2-5.3.0/lib/node_modules/pm2/node_modules/commander/index.js:474:21)
    at Timeout._onTimeout (/nix/store/kp4jprgxfkr2byxnav6didr8lmypvj65-pm2-5.3.0/lib/node_modules/pm2/lib/binaries/CLI.js:206:15)
    at listOnTimeout (node:internal/timers:569:17)
    at process.processTimers (node:internal/timers:512:7)

Node.js v18.16.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246807
