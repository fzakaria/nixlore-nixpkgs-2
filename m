From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos.tests.docker_was_broken_by_docker_19.03.4_=E2=86=92_20.10?= =?utf-8?q?.2_upgrade?=
Date: Fri, 15 Jan 2021 00:19:51 +0000
Message-ID: <109416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109416
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The channel-blocking [`nixos.tests.docker` test](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.docker.x86_64-linux) is failing (hangs forever and times out). I confirmed that the problem was introduced by commit b451286b1f56a65ad37fb606b7a77e73b10911e5 “docker: 19.03.4 -> 20.10.2 (#108960)”.

**To Reproduce**
`nix build -Lf . nixosTests.docker`

**Notify maintainers**
@petabyteboy @offlinehacker @tailhook @vdemeester @periklis @NeQuissimus 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 21.03.git.8f43f236a74 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre262347.257cbbcd3ab"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [docker]
# a list of nixos modules affected by the problem
module: [virtualisation.docker]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109416
