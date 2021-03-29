From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] add protoc-gen-* for https://github.com/twitchtv/twirp
Date: Mon, 29 Mar 2021 15:08:03 +0000
Message-ID: <117944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117944
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add protoc-generators for

- [Twirp](https://github.com/twitchtv/twirp)
- [Go protobuf generator plugin](https://google.golang.org/protobuf)
- [Twirp PHP](https://github.com/twirphp/twirp)
- [Twirp Swagger](https://github.com/elliots/protoc-gen-twirp_swagger)
- [Twirp Typescript](https://github.com/larrymyers/protoc-gen-twirp_typescript)

I've been using these generators for a few months now and wanted to add them to nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/6nywxgvn8igpffargykrcwsqrw3b46x1-protoc-gen-go-1.26.0	   7.3M
/nix/store/v2ipwdha5s1nbvk1zphhrhanbni823zw-protoc-gen-twirp-7.1.1	   8.6M
/nix/store/c4hbclyc19navmdzkinsksyngdg5xaj7-protoc-gen-twirp_php-0.6.0	  39.6M
/nix/store/dp041dlkqvr0zbgb9kq3aa80hviyzy3v-protoc-gen-twirp_swagger-unstable-2021-03-29	  37.6M
/nix/store/76jxxb66fg7wakwbqbvi2iz4vg6qnylm-protoc-gen-twirp_typescript-unstable-2021-03-29	   5.4M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117944
base-commit: 779ef0a43dca70763e23187b476db5e1c1326c54
