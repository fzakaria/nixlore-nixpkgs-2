From: "holmanb" <holmanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD cloud-init support is broken
Date: Tue, 10 May 2022 23:10:15 +0000
Message-ID: <151507.c1122998617@nixpkgs.nixlore.dev>
In-Reply-To: <151507@nixpkgs.nixlore.dev>
References: <151507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151507#issuecomment-1122998617
X-GitHub-Login: holmanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I never used lxd really for a long time. I just happened to upgrade it once, when testing stuff. It's also news to me that it supports cloud-init.

[here are the related docs](https://cloudinit.readthedocs.io/en/latest/topics/datasources/lxd.html) :)

Confirming that this should work. Can't comment on its status on Nix, but this is the output I would expect (as described by the original reporter):
```bash
arc/tmp cat << EOF >config.yml
#cloud-config
runcmd:
  - touch /run/cloud-config-did-run
EOF

lxc launch ubuntu: x --config=user.user-data="$(cat config.yml)"
lxc exec x -- bash -c "cloud-init status --wait"
Creating x
Starting x                                
..........................................
status: done
arc/tmp lxc exec x -- bash -c "ls /run/cloud-config-did-run"
/run/cloud-config-did-run
```
## Debugging info:

I can't comment on the LXD side of things, but I can give a couple of pointers where to get started debugging. I don't use nix currently so I can't help with the debugging itself.

The LXD datasource is detected via [a unix socket](https://github.com/canonical/cloud-init/blob/948a9e2ebd1bc7925e1a1590f6ce62e3cad4be8c/tools/ds-identify#L820) for containers, which is used for passing the cloud-config. Additionally the [board dmi data](https://github.com/canonical/cloud-init/blob/948a9e2ebd1bc7925e1a1590f6ce62e3cad4be8c/tools/ds-identify#L830) detected by systemd-detect-virt must be passed in correctly.

I would start by checking that those two things work correctly inside the container. If either is missing, cloud-init will fail.
