From: "spacelatte" <spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] openfortivpn: fix on darwin
Date: Mon, 25 Oct 2021 12:56:27 +0000
Message-ID: <142854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make ppp optional since it's already provided by the system

###### Motivation for this change

- `openfortivpn` is not installable on Darwin due to `ppp` isn't available on the platform.
- The `ppp` is already provided by the macOS itself...

![image](https://user-images.githubusercontent.com/5755154/154065314-520a9468-84b8-4e7f-8ab9-8a9de926720e.png)


###### Things done

- Makes `ppp` optional dependency. Used in Linux but not Darwin

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142854
base-commit: 771f110d9ce91561c7a8ffe006195e30dcd3656c
