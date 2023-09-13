From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build Rust programs on darwin
Date: Wed, 13 Sep 2023 19:05:57 +0000
Message-ID: <254104.c1718168361@nixpkgs.nixlore.dev>
In-Reply-To: <254104@nixpkgs.nixlore.dev>
References: <254104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254104#issuecomment-1718168361
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working fine here:

```console
$ nix shell nixpkgs/master#cargo --command bash -c 'cargo init foo; cd foo; cargo build; cargo run'
     Created binary (application) package
   Compiling foo v0.1.0 (/private/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.mgZlD11pdm/foo)
    Finished dev [unoptimized + debuginfo] target(s) in 0.30s
    Finished dev [unoptimized + debuginfo] target(s) in 0.00s
     Running `target/debug/foo`
Hello, world!
$ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.5`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/iybmq7v6fkj5kdm2zdvx35j4h9vjihfq-source`
```
