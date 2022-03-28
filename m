From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make implications of `security.pam.yubico.enable` more obvious
Date: Mon, 28 Mar 2022 13:27:41 +0000
Message-ID: <166076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166076
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling `security.pam.yubico.enable` will allow the yubikey to be used for **every** PAM service that is not overriden via `security.pam.services.<name>.yubicoAuth = false`. I was quite astonished to be able to `ssh` into my machine without having to enter any password, just because the Yubikey was plugged into the target host.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `security.pam.yubico.enable = true` in your NixOS config and configure the challenge-response cipher. `security.pam.yubico.control = "sufficient"` is probably required aswell.
2. Set `services.openssh.enable = true`.
3. Plug your Yubikey into your computer.
4. `ssh` into your machine from every other computer in your network.

### Expected behavior
This should not be the "default" behaviour. The problematic part in the above configuration is `security.pam.yubico.enable`.
In my opinion (without much knowledge on the topic) the option should be deprecated. Less extreme options include:

- Disabling `security.pam.services.sshd.yubicoAuth` by default.
- Throwing a warning when setting `security.pam.yubico.enable`

User @lvkm:matrix.org has also [mentioned their concerns about](https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$0HSeisSC8Oj68grIg16klAUtZTsxhLCNoeoYURgQdpk?via=nixos.org&via=matrix.org&via=tchncs.de) https://github.com/NixOS/nixpkgs/blob/1d08ea2bd83abef174fb43cbfb8a856b8ef2ce26/nixos/modules/services/networking/ssh/sshd.nix#L512

### Notify maintainers

@dtzWill (sorry for putting you here, it's been a long time since you've worked on `security.pam`)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166076
