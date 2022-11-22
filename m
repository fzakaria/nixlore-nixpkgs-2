From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression of revisionWithDefault from lib/trivial.nix
Date: Tue, 22 Nov 2022 12:14:02 +0000
Message-ID: <202244.c1323571228@nixpkgs.nixlore.dev>
In-Reply-To: <202244@nixpkgs.nixlore.dev>
References: <202244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202244#issuecomment-1323571228
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you show what the error is on nix 2.3< because error reporting has improved since then

I tried in my CI for my repo on GitHub, not sure you can see the logs but here's the build with nix 2.6: https://github.com/etu/nixconfig/actions/runs/3518086147/jobs/5896609626

Relevant bits:
```console
# nix installed:
  ~~> Setting up the default profile
  installing 'nix-2.6.1'
  building '/nix/store/gzyhl5kzycbw25km6raj1l5vgzil3iq7-user-environment.drv'...
  installing 'nss-cacert-3.66'
  building '/nix/store/l6pb1dxah695bqg70dvrcy1m4c5fsrbj-user-environment.drv'...
  
  ~~> Setting up the nix-daemon systemd service
  Created symlink /etc/systemd/system/nix-daemon.service → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.service.
  Created symlink /etc/systemd/system/sockets.target.wants/nix-daemon.socket → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.socket.
  Created symlink /etc/systemd/system/nix-daemon.socket → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.socket.
  Alright! We're done!

# Run nix-build '<nixpkgs/nixos>' -I nixos-config=./hosts/private-laptop/configuration.nix -A system
copying path '/nix/store/mznslxrbaiwg25cw0kjh5pcmdl792bi4-config.el' from 'https://etu.cachix.org/'...
error: a string that refers to a store path cannot be appended to a path

       at /home/runner/work/nixconfig/nixconfig/nix/nixos-unstable/lib/sources.nix:193:30:

          192|               then path
          193|               else toString (/. + "${base}/${path}");
             |                              ^
          194|         in if pathIsRegularFile path
(use '--show-trace' to show detailed location information)
Error: Process completed with exit code 1.
```
And here's the build with nix 2.11: https://github.com/etu/nixconfig/actions/runs/3518111690/jobs/5896663579
```console
# nix installed:
  ~~> Setting up the default profile
  installing 'nix-2.11.1'
  building '/nix/store/1rsghfzhjmzwm2j3hca5803z4gvmpr02-user-environment.drv'...
  installing 'nss-cacert-3.80'
  building '/nix/store/x6mlg3gy8r657pd9l6md17fpb5ah2p8v-user-environment.drv'...
  
  ~~> Setting up the nix-daemon systemd service
  Created symlink /etc/systemd/system/nix-daemon.service → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.service.
  Created symlink /etc/systemd/system/sockets.target.wants/nix-daemon.socket → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.socket.
  Created symlink /etc/systemd/system/nix-daemon.socket → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.socket.
  Alright! We're done!

# Run nix-build '<nixpkgs/nixos>' -I nixos-config=./hosts/private-laptop/configuration.nix -A system
copying path '/nix/store/mznslxrbaiwg25cw0kjh5pcmdl792bi4-config.el' from 'https://etu.cachix.org/'...
error: a string that refers to a store path cannot be appended to a path

       at /home/runner/work/nixconfig/nixconfig/nix/nixos-unstable/lib/sources.nix:193:30:

          192|               then path
          193|               else toString (/. + "${base}/${path}");
             |                              ^
          194|         in if pathIsRegularFile path
(use '--show-trace' to show detailed location information)
Error: Process completed with exit code 1.
```
