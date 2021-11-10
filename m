From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubikey-agent can't find pinentry
Date: Wed, 10 Nov 2021 18:06:27 +0000
Message-ID: <145392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145392
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The new change to yubikey-agent [here](https://github.com/FiloSottile/yubikey-agent/commit/1060f1cd58a92837367d356b63b17ced31231e1c) breaks yubikey-agent on NixOS. The upstream library used to be github.com/gopasspw/gopass and switched to github.com/gopasspw/pinentry. This new repo is a copy of the pinentry code of gopass, but without the commit history. Unfortunately the behavior of finding the pinentry binary changed here from just returning pinentry of the `PATH` variable to actually using `gpgconf` to [determine the path](https://github.com/gopasspw/pinentry/blob/main/pinentry_others.go).
`gpgconf` returns the (hard-coded) path to the relative pinentry binary in the gnupg folder. Since there is none (and the choice of pinentry flavor is left up to the gpg-agent so it didn't concern anyone), it now fails. 

This is a known problem of gpgconf, and something that is probably not easily fixed. For reference, here are the somewhat related issues: #92084, #97861.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable yubikey-agent (`services.yubikey-agent.enable`)
2. start yubikey-agent

It returns `PIN entry program "/nix/store/w1vdk0pi7jakzc8ndwgrzc2z9ic1x1wa-gnupg-2.2.27/bin/pinentry" not found!`

### Expected behavior
Yubikey-agent should start.

### Additional context
I submitted an upstream PR with a small fix that allows the upstream library to fall back to the PATH pinentry when the path returned by gpgconf doesn't exist. See [here](https://github.com/gopasspw/pinentry/pull/2). 
If @dominikschulz agrees with the changes, and yubikey-agent uses the new version of the library, it should work again.

### Notify maintainers
@philandstuff and @rawkode 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(florian): `"agenix"`
 - channels(root): `"nixos-21.11pre328987.c935f5e0add, agenix, nixpkgs-21.11pre327990.4789953e5c1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145392
