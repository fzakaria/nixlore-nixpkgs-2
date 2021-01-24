From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.dockerTools broken on macOS
Date: Sun, 24 Jan 2021 07:45:03 +0000
Message-ID: <110665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110665
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`dockerTools` seems to be broken on latest unstable channel for macOS.

**To Reproduce**
Steps to reproduce the behavior:

1. Create a hello-docker.nix file and fill it with the contents from the hello-docker tutorial.
2. Run `nix-build hello-docker.nix`
```
.
└── hello-docker.nix

Developer/Nix/hello
➜ bat hello-docker.nix && nix-build hello-docker.nix                             ~/Developer/Nix/hello
───────┬───────────────────────────────────────────────────────────────────────────────────────────────
       │ File: hello-docker.nix
───────┼───────────────────────────────────────────────────────────────────────────────────────────────
   1   │ { pkgs ? import <nixpkgs> {} }:
   2   │
   3   │ pkgs.dockerTools.buildImage {
   4   │   name = "hello-docker";
   5   │   config = {
   6   │     Cmd = [ "${pkgs.hello}/bin/hello" ];
   7   │   };
   8   │ }
───────┴───────────────────────────────────────────────────────────────────────────────────────────────
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: attribute 'moby' missing, at /nix/store/iw76wg6kkfafdvcmpl8qwlvzlnyz0zfc-nixpkgs-21.03pre265561.9d6fd2ba135/nixpkgs/pkgs/build-support/docker/default.nix:123:14
(use '--show-trace' to show detailed location information)
```
**Expected behavior**
A docker image should be built.

**Screenshots**
N/A, see the terminal output above.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
No maintainers listed.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.2.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(davidlewis): `"darwin, home-manager, nixpkgs-21.03pre265561.9d6fd2ba135"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/davidlewis/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110665
