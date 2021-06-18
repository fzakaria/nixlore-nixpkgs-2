From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unbound module: forward-zone generated incorrectly
Date: Fri, 18 Jun 2021 18:34:07 +0000
Message-ID: <127386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127386
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When generating a forward-zone, the new unbound module in 21.05 doesn't seem to generate valid syntax when using the example format:

The docs give the example to use:
```
      services.unbound.settings.forward-zone = [{
          name = ".";
          forward-addr = [ # Your current services.unbound.forwardAddresses ];
      }];
```
But doing this, with say `forward-addr = [ "1.1.1.1" ];`
results in this block for the forward-zone:
```
      forward-zone:
         forward-addr: 1.1.1.1
         name: .
```
which results in a syntax error from unbound apparently due to the missed indentation

A valid format would look like:
```
      forward-zone:
         name: "."
             forward-addr: 1.1.1.1
```
**To Reproduce**
Steps to reproduce the behavior:
1. Enable unbound and include the example forward-zone settings. Include some other settings which would appear after it (possibly unnecessary)
2. Start the system
3. Unbound.conf will fail to start, unbound-checkconf will report a syntax error on the next line after forward-zone

**Expected behavior**
The example code will produce a valid forward-zone block

**Additional context**
This build uses the fork from https://github.com/NixOS/nixpkgs/pull/124799/files because otherwise I couldn't even get to this point

**Notify maintainers**

@rissson

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.104, NixOS, 21.11pre-git (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05.906.cedcf2565c6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: unbound
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127386
