From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] imagemagick: unbreak for aarch64
Date: Thu, 30 Sep 2021 20:38:00 +0000
Message-ID: <140077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140077
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

With the newly added libjxl dependency it was broken, since libjxl
doesn't build on aarch64 (https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-866388610). Remove that dependency if we're building for
aarch64 for now, until the compiler / library is fixed.

I'm not sure if this is the right approach, or if there's some way I can use the meta.broken tags to determine if libjxl should be included. I'd like some guidance on that.

Merging in staging-next since jxl was added in staging, and this should only affect aarch64.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140077
base-commit: c641792c36f83df6122172f85f0f662d86e15f60
