From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wolfram-engine: unable to log in unless with root account
Date: Tue, 11 Oct 2022 09:35:56 +0000
Message-ID: <195502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195502
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing and registering on the website, it prompts you to run `wolframscript` to log in. When logging in with a correct user name and password, it fails to activate unless run as root.

```
The Wolfram Engine could not be activated using your Wolfram ID.

This may have occurred because WolframScript has already activated a different
 installation of the Wolfram Engine using your account's limited
 free activation keys. Only two keys are generated
 when you create a free Wolfram Engine license using
 https://www.wolfram.com/engine/free-license/.

For additional Wolfram Engine keys, contact Wolfram Research at
 https://www.wolfram.com/contact-us/.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `wolfram-engine`
2. register for wolfram engine
3. run `wolframscript` and log in

### Expected behavior

Logs in successfully for all accounts no matter if it is root or not

### Notify maintainers

@fedeinthemix 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.11 (Raccoon), 22.11pre411613.7e52b35fe98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.05.tar.gz, nixos"`
 - channels(beef): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195502
