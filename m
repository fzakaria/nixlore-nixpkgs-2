From: "c-wicklein" <c-wicklein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bad CPU type in executable /nix/store/0ihnd9fxych0030mxhg50pz0fivzpmmq-sh
Date: Tue, 08 Aug 2023 00:24:03 +0000
Message-ID: <247836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247836
X-GitHub-Login: c-wicklein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`/nix/store/0ihnd9fxych0030mxhg50pz0fivzpmmq-sh` is an `x86_64` executable, so it won't run on my `aarch64` Mac, and this executable appears to be fundamental to pretty much every other derivation I'm interested in.  The URL `http://tarballs.nixos.org/stdenvdarwin/aarch64/20acd4c4f14040485f40e55c0a76c186aa8ca4f3/sh` suggests to me that a this should have been an `aarch64` executable and that an `x86_64` binary was provided by mistake.  I suspect the problem began between 7/25 and today.

```
me@mbp16-chris ~ % cat  /nix/store/gxzl4vmccqj89yh7kz62frkxzgdpkxmp-sh.drv
Derive([("out","/nix/store/0ihnd9fxych0030mxhg50pz0fivzpmmq-sh","r:sha256","d25e7d7add9f51258d127aafdc9a6f248143167ce3ff7cea1e3225ba68eea39e")],[],[],"builtin","builtin:fetchurl",[],[("builder","builtin:fetchurl"),("executable","1"),("impureEnvVars","http_proxy https_proxy ftp_proxy all_proxy no_proxy"),("name","sh"),("out","/nix/store/0ihnd9fxych0030mxhg50pz0fivzpmmq-sh"),("outputHash","17m3xrlbl99j3vm7rzz3ghb47094dyddrbvs2a6jalczvmx7spnj"),("outputHashAlgo","sha256"),("outputHashMode","recursive"),("preferLocalBuild","1"),("system","builtin"),("unpack",""),("url","http://tarballs.nixos.org/stdenv-darwin/aarch64/20acd4c4f14040485f40e55c0a76c186aa8ca4f3/sh"),("urls","http://tarballs.nixos.org/stdenv-darwin/aarch64/20acd4c4f14040485f40e55c0a76c186aa8ca4f3/sh")])%                            me@mbp16-chris ~ % 
```

```
sandbox-exec: execvp() of '/nix/store/0ihnd9fxych0030mxhg50pz0fivzpmmq-sh' failed: Bad CPU type in executable
error: builder for '/nix/store/7kcayxwk8khycxw1agmcyfm9vpsqpw4s-bootstrap-tools.drv' failed with exit code 71;
       last 1 log lines:
       > sandbox-exec: execvp() of '/nix/store/0ihnd9fxych0030mxhg50pz0fivzpmmq-sh' failed: Bad CPU type in executable
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/me/.nix-defexpr/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247836
