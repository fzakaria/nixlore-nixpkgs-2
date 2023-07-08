From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sat, 08 Jul 2023 09:41:09 +0000
Message-ID: <238323.c1626988183@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1626988183
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hook override is probably still necessary if we don't want to alter in what stages `cctools` is referenced from.

I did a quick `nix-tree` check to see `cctools-port` references in `staging`, `with hook override` and `without hook override`.

staging:
```
cctools-port ref 1 -> stdenv-darwin
cctools-port ref 2 -> bootstrap-stage-xclang-stdenv-darwin
cctools-port ref 3 -> cctools-binutils-darwin-wrapper
cctools-port ref 4 -> bootstrap-stage1-sysctl-stdenv-darwin
```

with hook override in stage1:
```
cctools-port ref 1 -> cctools-binutils-darwin-wrapper
cctools-port ref 2 -> bootstrap-stage-xclang-stdenv-darwin
cctools-port ref 3 -> stdenv-darwin
cctools-port ref 4 -> bootstrap-stage1-sysctl-stdenv-darwin
```

without hook override in stage1:
```
cctools-port ref 1 -> cctools-binutils-darwin-wrapper
cctools-port ref 2 -> stdenv-darwin
cctools-port ref 3 -> bootstrap-stage2-CF-stdenv-darwin
cctools-port ref 4 -> bootstrap-stage2-CF-stdenv-darwin
```

As you can see `staging` and `with hook override` are equivalent, while `cctools` in `without hook override` was moved to `bootstrap-stage2-CF-stdenv-darwin`.

I don't really have a good enough understanding of the darwin bootstrap process to tell if this is good or not. My intention with this PR is just to make the `cctools` reference the store path, without changing existing bootstrapping behavior.
