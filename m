From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smokeping: service can't find `fping6`, fails to build system
Date: Sun, 19 Sep 2021 21:44:55 +0000
Message-ID: <138581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138581
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On a system with `services.smokeping.enable = true;` enable build now fails as:

```
nixpkgs-master $ nix build --no-link -f nixos system --keep-going
...
Checking that Nix store paths of all wrapped programs exist... FAIL
The path /nix/store/kr2sr80g9ny74im6m6dyh9v44hnzm261-fping-5.0/bin/fping6 does not exist!
Please, check the value of `security.wrappers."fping6".source`.
```

I suspect it started happening after `fping` package stopped providing `fping6` binary.

### Notify maintainers

@erictapen 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fping
# a list of nixos modules affected by the problem
module: services.smokeping
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138581
