From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Wed, 07 Oct 2020 12:29:54 +0000
Message-ID: <93457.c704902123@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-704902123
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat sorry for the troubles, I'm trying to understand what's going wrong.

https://github.com/NixOS/nixpkgs/issues/99236#issuecomment-704708960 reports the following error related to AppArmor, which I can't make sense of:
```
a 'aarch64-linux' with features {} is required to build '/nix/store/dhwnmrcdsz42d7sb9j2hb19z4j66wnql-apparmor-parser-2.13.4.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}"
```

But https://github.com/NixOS/nixpkgs/issues/99236#issuecomment-704781000 reports an other error, which makes more sense to me:
```
attempted to realize '/nix/store/4shyj8ckj7f6lxy5jvk0d9spx99dhgsi-apparmor-utils-2.13.4.drv' during evaluation but 'allow-import-from-derivation' is false"
```
So the error appears to be located into the `apparmor-parser` derivation, which is changed by this PR only to fix paths in upstream's `parser/rc.apparmor.functions`:
https://github.com/ju1m/nixpkgs/blob/fb6d63f3fdd95a5468d43a0693c8ca7c1894363f/pkgs/os-specific/linux/apparmor/default.nix#L222-L224

I'm not aware of this PR requiring `allow-import-from-derivation`, maybe someone would see something obviously wrong in the way I patch `apparmor-parser`? Like using `$out` or `${./fix-rc.apparmor.functions.sh}`?

I'm trying to learn to use `hydra` to reproduce the problem myself in order to bisect it further down using:
```
nix-shell -p hydra-unstable --run 'NIX_PATH= hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose --show-trace'
```
I've never done it, I don't have a clear view of what it's trying to do, and I'm expecting many hours of buildtime considering the low power of my computer, or more if I have to restart it for whatever reason.
