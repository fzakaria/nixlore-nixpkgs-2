From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix cross-compilation with CGO_ENABLED=1
Date: Fri, 25 Dec 2020 14:05:35 +0000
Message-ID: <107553.c751254169@nixpkgs.nixlore.dev>
In-Reply-To: <107553@nixpkgs.nixlore.dev>
References: <107553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107553#issuecomment-751254169
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314

Before that line introduced in this PR, things are set as follows:
```
declare -x CC="gcc"
declare -x NIX_CC="/nix/store/b96dqbx6pri2xp2xxlq6i269virrdaw6-gcc-wrapper-9.3.0"
declare -x NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu="1"
```

The change sets `CC` to this:
```
export CC=/nix/store/lni6s5gfxaw9qf51nwi3zc466lf6ll3f-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin/aarch64-unknown-linux-gnu-cc
```

I'm not really sure where that previous `gcc` is pointing to and how to interpret this - I'm not involved enough with our cc wrappers.
