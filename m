From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Github-desktop broken since update to NixOS 23.05 due to dependency on openssl-1.1.1u
Date: Thu, 15 Jun 2023 14:57:42 +0000
Message-ID: <237944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237944
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since updating my systems to NixOS 23.05 the package `github-desktop` is no longer usable. It depends on `openssl-1.1.1u` which is marked as insecure. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run NixOS 23.05
2. Attempt to add `github-desktop` to your configuration

### Expected behavior
The system / home-manager flake is supposed to build with `github-desktop`. 

### Additional context

I get the following error shown below. Nix then tells me to do a bunch of workarounds such as `export NIXPKGS_ALLOW_INSECURE=1` or adding the package into the list of allowed packages. Which is not ideal for my flakes-based setup with multiple machines.

I am not sure why `github-desktop` depends on an outdated version of openssl in the first place, but maybe there is another way to get this solved permanently?

```console
error: Package ‘openssl-1.1.1u’ in /nix/store/0yzh1r9mhsr4vp5w96y3i0jgz3m2qzv6-source/pkgs/development/libraries/openssl/default.nix:210 is marked as insecure, refusing to evaluate.


Known issues: 
- OpenSSL 1.1 is reaching its end of life on 2023/09/11 and cannot be supported through the NixOS 23.05 release cycle. https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/
```

### Notify maintainers
@dan4ik605743

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237944
