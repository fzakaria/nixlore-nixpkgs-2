From: "FranciscoKurpiel" <FranciscoKurpiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git can't pull from http repositories when executed on buildFHSUserEnv
Date: Wed, 11 Jan 2023 16:25:37 +0000
Message-ID: <210223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210223
X-GitHub-Login: FranciscoKurpiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building a bazel project that includes on WORKSPACE a `git_repository` with an https url:

Git fails to clone https repositories when running with buildFHSUserEnv, even when `cacert` is included. This is necessary to build go projects with bazel, if WORKSPACE have a reference to a repository using https.

### Steps To Reproduce
Steps to reproduce the behavior:
shell.nix:
```
# vim: set expandtab sw=2 ts=2:
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "bazel-build";
  targetPkgs = pkgs: with pkgs; [
    cacert
    git
  ];
}).env
```
```bash
nix-shell --pure
git clone https://github.com/bazelbuild/rules_go.git
```
### Expected behavior
Repository is cloned.

### Screenshots
![image](https://user-images.githubusercontent.com/11741077/211855266-330f2ce9-2889-4864-831d-4fc1a6558bcc.png)

### Additional context
This is a minimum reproducible procedure. The actual need is to work with bazel on a project that includes go, and WORKSPACE file has references to git repository using https. Building has to be done with `buildFHSUserEnv` and `--pure`, and the git command line will be used to try to clone the repository.

The WORKSPACE that originally caused the issue includes:
```bazel
git_repository(
    name = "io_bazel_rules_go",
    remote = "https://github.com/bazelbuild/rules_go.git",
    commit = "8d309d5af15814b4096d80b60f80fa86128c43f2"
)
```
When building something that uses it, the reported git error happens.

### Notify maintainers
@mboes @libjared

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05pre441271.c07552f6f7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(xyko): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210223
