From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulumiPackages.pulumi-language-nodejs: init at 3.49.0
Date: Fri, 16 Dec 2022 17:38:17 +0000
Message-ID: <206433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206433
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Added `pulumi-language-nodejs` binary, for use with `pulumi`, to allow execution of nodejs based pulumi projects.

###### Things done

This is my very first time trying to write any nix code, apart from very simple `shell.nix` definitions. And it's quite confusing truth be told.
That being said, by basically copying the existing `pulumi-language-python` code by @veehaitch , I got this build to work. However I would greatly appreciate any comments on what I have done wrong, since it's very likely to be the case.

I actually wanted to DRY up some of the code, like sharing the `vendorHash` and go version `ldflags` between `pulumi-language-python` and `pulumi-language-nodejs`, but I couldn't figure out how to do that due to the confusing nature of the language and code structure. Thus would appreciate hints on how I could do this code DRYing.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - with go tests from pulumi source repo
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - by adding this built binary to $PATH using it in an existing pulumi nodejs TS project. Successfully ran `pulumi preview` and `pulumi up`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206433
base-commit: bf4294b338a33ee6bdd3115601539a63f62372a9
