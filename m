From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nscd breaks dns resolution
Date: Thu, 03 Dec 2020 19:43:02 +0000
Message-ID: <105820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105820
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

DNS resolution does not work while `nscd` is running.

**To Reproduce**
Steps to reproduce the behavior:

```
> curl nixos.org                                                                                                                                           
curl: (6) Could not resolve host: nixos.org                                                                                                                                                                                                                                                                                    
> systemctl stop nscd
> curl nixos.org
Redirecting to https://nixos.org/
```

**Expected behavior**
DNS resolution should work

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
    @edolstra
    @jameysharp
    @vcunat
    @flokli
    @volth
    @shlevy
    @matthewbauer
    @offlinehacker
    @e-user

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 20.09.2063.f900be57309 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105820
