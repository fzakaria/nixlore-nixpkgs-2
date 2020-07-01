From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slack does not work with kernelPackages set to linuxPackages_latest_hardened
Date: Wed, 01 Jul 2020 19:41:53 +0000
Message-ID: <91973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91973
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If `boot.kernelPackages` is set to `pkgs.linuxPackages_latest_hardened`, `slack` will refuse to launch due to the following error:

```
[4669:0701/213102.789623:FATAL:setuid_sandbox_host.cc(157)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/4hjwhz43wmbwywc8iqb47v3mpdaiapnd-slack-4.4.3/lib/slack/chrome-sandbox is owned by root and has mode 4755.
fish: “slack” terminated by signal SIGTRAP (Trace or breakpoint trap)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Configure NixOS with `boot.kernelPackages = pkgs.linuxPackages_latest_hardened`
2. Configure NixOS with `environment.systemPackages = [ pkgs.slack ];
3. Run slack

**Expected behavior**
Slack should launch successfully.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@NeQuissimus 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.19-hardened, NixOS, 20.09.20200630.b3251e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200622_334e26b`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - channels(terje.larsen): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute:
- slack
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91973
