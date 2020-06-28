From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS power.ups module does not generate all needed config files
Date: Sun, 28 Jun 2020 18:34:21 +0000
Message-ID: <91681.c650804664@nixpkgs.nixlore.dev>
In-Reply-To: <91681@nixpkgs.nixlore.dev>
References: <91681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91681#issuecomment-650804664
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was struggling with the same problem as @cmm until I noticed this bug report.  After copying and editing `upsd.conf.sample`, `upsd.users.sample`, and `upsmon.conf.sample` from `/nix/store/...nut-2.7.4/etc/` to `/etc/nut/` (and setting `chmod 600` on all those files), I was able to get it to work.

I think this should be more discoverable.  If it's not appropriate to copy those sample files to `/etc/nut/` on the users behalf, there should at least be detailed instructions on the `power.ups.enable` option to explain what else needs to be done. 

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.47, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
