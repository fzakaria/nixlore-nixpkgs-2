From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: purple-signal build result is wrong
Date: Fri, 26 Aug 2022 10:59:38 +0000
Message-ID: <188384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188384
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *purple-signal*
2. Use this as plugin for pidgin. Pidgin will not find it, as the output of the derivation are not as expected.

### Build log[
First hydra build: https://hydra.nixos.org/build/185891500/log
Last hydra build: https://hydra.nixos.org/build/187887821/log

### Additional context
The generated output is within the wrong folder. It is expected to have folders `/lib/purple-2/` and `/share/`, but actually everything is within a subfolder `/nix/`.
The expected structure can be compared with https://hydra.nixos.org/build/187587180/nixlog/1.
Got added via: https://github.com/NixOS/nixpkgs/pull/183590

### Notify maintainers
@hufman 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-124-generic, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(daniels): `"home-manager, nixpkgs, phps"`
 - nixpkgs: `/home/daniels/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188384
