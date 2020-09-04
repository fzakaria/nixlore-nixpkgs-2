From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mosh-client interactions not completely hermetic
Date: Fri, 04 Sep 2020 00:59:08 +0000
Message-ID: <97061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97061
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When running the `mosh` program in a context where `$PATH` is not set up perfectly for nix usage, running `mosh foo.example.com` fails to run, saying it can not count colors.

**To Reproduce**
Steps to reproduce the behavior:
1. Run mosh in a "clean" env without any nix paths on it: `env -i /run/current-system/sw/bin/mosh foo.example.com`
2. observe that it's unable to exec `mosh-client`:
  ```
Can't exec "mosh-client": No such file or directory at /nix/store/ixa7f6icfr92wxi8p1qv220b1pazgcrz-mosh-1.3.2/bin/.mosh-wrapped line 305.
Can't count colors: No such file or directory
```

**Expected behavior**

An attempt to connect to `foo.example.com`

**Additional context**

I suspect this could easily be fixed by making the wrapper that mosh installs prefix the mosh bin to `$PATH`.

**Notify maintainers**
@viric 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(asf): `"darwin, nixpkgs-20.09pre241765.7bc3a08d3a4"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/asf/.nix-defexpr/channels/nixpkgs
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.mosh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97061
