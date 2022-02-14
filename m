From: "bikallem" <bikallem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to increate ulimit nofile when using systemd
Date: Mon, 14 Feb 2022 09:35:17 +0000
Message-ID: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964
X-GitHub-Login: bikallem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am looking to increase the maximum no. of open file descriptors in nixos using the following

```
security.pam.loginLimits = [
      {domain = "*";type = "-";item = "nofile";value = "8192";}
  ];
```

I did both `sudo nixos-rebuild switch` and `reboot` . However, I still get `1024` when I do `ulimit -a` ? Is there something that I am missing?

### Steps To Reproduce
1. add following lines to  `/etc/nixos/configuration.nix`
```
security.pam.loginLimits = [
      {domain = "*";type = "-";item = "nofile";value = "8192";}
  ];
```
2. `sudo nixos-rebuild switch`
3. `ulimit -a`  

### Expected behavior
`ulimit -a` should report 8192 but it still display 1024.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos"`
 - channels(bikal): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159964
