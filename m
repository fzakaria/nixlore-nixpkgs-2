From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv silently fails to mount if directory exists on host
Date: Wed, 21 Oct 2020 14:51:18 +0000
Message-ID: <101256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101256
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`buildFHSUserEnv` failed to mount `/opt` directory also existing on the host but executed its `runScript` anyway which then failed because files were missing.

**To Reproduce**

1. Write the following to `foo.nix`:
```
with import <nixpkgs> { };
buildFHSUserEnv {
  name = "foo";
  extraBuildCommands = ''
    mkdir $out/opt
    touch $out/opt/bar
  '';

  runScript = "ls --color=always -hal /opt";
}
```
2. Ensure the host has an `/opt` with e.g. `sudo mkdir /opt`.
3. Run `$(nix-build foo.nix --no-out-link)/bin/foo` and observe `/opt` is not owned by the user and does not contain the `bar` file.

**Expected behavior**
It should mount the `/opt` included in the user env in place of the host's `/opt` or if that is not possible, it should fail with a helpful error message before running the `runScript`.

**Notify maintainers**
@yegortimoshenko

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.16, NixOS, 20.09.git.82fdc070adc (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(tg): `"nixpkgs-20.09pre242495.3c0e3697520"`
 - channels(root): `""`
 - nixpkgs: `/home/tg/cfg/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101256
