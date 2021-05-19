From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvisor: Depends on Go 1.14
Date: Wed, 19 May 2021 00:36:58 +0000
Message-ID: <123601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123601
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: nixos.gvisor (gvisor)

current version: 1.14
desired version: 1.16

###### Notify maintainers

maintainers: @andrew-d

###### Note for maintainers

Please tag this issue in your PR.

## Additional
```
$ nix-shell --run "colmena build -f nix/hive.nix"
[INFO ] Enumerating nodes...
[INFO ] Selected all 5 nodes.
     (...) ❌ 0s Evalation failed: Nix exited with error code: 1
[ERROR] Evaluation of 5 nodes failed. Logs:
[ERROR] error: Package ‘go-1.14.15’ in /nix/store/q5cl71pgl7ia32llcr79qmwh4dhpgg8g-nixpkgs-src/pkgs/development/compilers/go/1.14.nix:264 is marked as insecure, refusing to evaluate.
[ERROR] 
[ERROR] 
[ERROR] Known issues:
[ERROR]  - Support for Go 1.14 ended with the release of Go 1.16: https://golang.org/doc/devel/release.html#policy
[ERROR] 
[ERROR] You can install it anyway by allowing this package, using the
[ERROR] following methods:
[ERROR] 
[ERROR] a) To temporarily allow all insecure packages, you can use an environment
[ERROR]    variable for a single invocation of the nix tools:
[ERROR] 
[ERROR]      $ export NIXPKGS_ALLOW_INSECURE=1
[ERROR] 
[ERROR] b) for `nixos-rebuild` you can add ‘go-1.14.15’ to
[ERROR]    `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
[ERROR]    like so:
[ERROR] 
[ERROR]      {
[ERROR]        nixpkgs.config.permittedInsecurePackages = [
[ERROR]          "go-1.14.15"
[ERROR]        ];
[ERROR]      }
[ERROR] 
[ERROR] c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
[ERROR]    ‘go-1.14.15’ to `permittedInsecurePackages` in
[ERROR]    ~/.config/nixpkgs/config.nix, like so:
[ERROR] 
[ERROR]      {
[ERROR]        permittedInsecurePackages = [
[ERROR]          "go-1.14.15"
[ERROR]        ];
[ERROR]      }
[ERROR] 
[ERROR] 
[ERROR] (use '--show-trace' to show detailed location information)
[ERROR] 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123601
