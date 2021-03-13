From: "jmatsushita" <jmatsushita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot set trailing white space with bash-prompt in nixos nix.extraOptions
Date: Sat, 13 Mar 2021 18:17:18 +0000
Message-ID: <116238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116238
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot set trailing white space with bash-prompt in nixos nix.extraOptions

**To Reproduce**
Steps to reproduce the behavior:
1. Change `configuration.nix` to
```nix
  nix = {
    package = pkgs.nixFlakes;
    extraOptions = ''
      bash-prompt = '\[nix-develop\] '
  '';
 };
```

2. `nixos-rebuild switch`
3. `nix develop`

Will show a prompt with the single quotes (same with double quotes, and not using quotes trims the whitespace at the end):
```bash
'[nix-develop] '
```

**Expected behavior**
Either surface the `bash-prompt` option in the `nix` attrSet or provide a syntax for properly escaping whitespace in `extraOptions`

**Screenshots**
![Screenshot from 2021-03-13 19-12-57](https://user-images.githubusercontent.com/356097/111039804-483a2980-8430-11eb-824e-1fd337ca6da2.png)


**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@edef1c

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.176, NixOS, 21.05.20210224.f6b5bfd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"home-manager-20.09, nixos-20.09.3301.42809feaa9f, unstable-21.05pre272380.f6b5bfdb470"`
 - channels(jun): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116238
