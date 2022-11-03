From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: `cargo` and `buildRustCrate` disagree on escaping of `rustc-env` directives (and probably more)
Date: Thu, 03 Nov 2022 04:37:42 +0000
Message-ID: <199298.c1301632017@nixpkgs.nixlore.dev>
In-Reply-To: <199298@nixpkgs.nixlore.dev>
References: <199298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199298#issuecomment-1301632017
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the issue is in this code in build-rust-crate/configure.nix:

```bash
     for env in $(sed -n "s/^cargo:rustc-env=\(.*\)/\1/p" target/build/${crateName}.opt); do
       export $env
     done
```

In our case, the `.opt` file still contains the full name and `sed` manages to extract it:

```
[shana@aya:~/programming/nixpkgs]$ sed -n "s/^cargo:rustc-env=\(.*\)/\1/p" /tmp/nix-build-rust_nix-rustc-env-escape-repro-0.1.0.drv-0/nix-rustc-env-escape-repro/target/build/nix-rustc-env-escape-repro.opt
SHOULD_BE_THREE_WORDS=first second third
```

but the `export` is not escaped at all: so it does `export SHOULD_BE_THREE_WORDS=first second third` which just exports `SHOULD_BE_THREE_WORDS=first` and the `second` and `third` bits are just ignored.

We can change it to `export "$env"` and it will work with spaces. I think there's no downside to it. I guess if someone wanted, they could craft a prank on nix users with this... I'll send a patch.
