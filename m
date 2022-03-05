From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.stable: point to nix_2_6
Date: Sat, 05 Mar 2022 09:16:05 +0000
Message-ID: <157618.c1059727303@nixpkgs.nixlore.dev>
In-Reply-To: <157618@nixpkgs.nixlore.dev>
References: <157618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157618#issuecomment-1059727303
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/162058#issuecomment-1059398890 I noticed `nix-doc` and `nix-plugins` build breakage on `master`. Bisect claims ff7ad14c4466a188c3e1273774c3cc2ba1b996fc `nixVersions.stable: point to nix_2_6` is the culprit in both cases.

```
$ nix build -f. nix-doc nix-plugins -L --keep-going
...
nix-plugins> /build/source/extra-builtins.cc: In function 'void extraBuiltins(nix::EvalState&, const nix::Pos&, nix::Value**, nix::Value&)':
nix-plugins> /build/source/extra-builtins.cc:45:19: error: 'class nix::EvalState' has no member named 'mkAttrs'
nix-plugins>    45 |             state.mkAttrs(*arg, 2);
nix-plugins>       |                   ^~~~~~~
...
nix-doc>   cargo:warning=plugin.cpp: In function 'void prim_getDoc(nix::EvalState&, const nix::Pos&, nix::Value**, nix::Value&)':
nix-doc>   cargo:warning=plugin.cpp:46:9: error: 'mkNull' was not declared in this scope
nix-doc>   cargo:warning=   46 |         mkNull(v);
nix-doc>   cargo:warning=      |         ^~~~~~
```
