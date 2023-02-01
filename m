From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `virtualisation.docker.enableOnBoot = false` does not work
Date: Wed, 01 Feb 2023 13:37:37 +0000
Message-ID: <213974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213974
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`virtualisation.docker.enableOnBoot = false` does not work. docker still starts on boot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add  `virtualisation.docker.enableOnBoot; virtualisation.docker.enable = true;`
2. apply configuration
### Expected behavior
docker doesn't start on boot, wantedby not set

### Screenshots
![image](https://user-images.githubusercontent.com/7735145/216056265-fd0f7adc-a53b-4871-94e2-8081ff30424f.png)

### Additional context
Problem is that wantedBy is set by the systemd service file shipped with docker. nixos would have to either disable wantedby with `wantedby=`  or strip it from the service file

Also note that it has been broken for some time, so changing the default for enableOnBoot to true might make sense, since it'll prob confuse users

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 23.05 (Stoat), 23.05.20221221.da32bb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(maciej): `""`
 - nixpkgs: `/nix/store/zrxfs7nrz1ylllgmnhpjy4za0aiv25mq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213974
