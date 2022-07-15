From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: do not forbid cross-builds from powerpc64le
Date: Fri, 15 Jul 2022 21:10:50 +0000
Message-ID: <181158.c1185946116@nixpkgs.nixlore.dev>
In-Reply-To: <181158@nixpkgs.nixlore.dev>
References: <181158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181158#issuecomment-1185946116
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I thought this list was more meant for hydra to use

Unfortunately this assertion triggers even outside of Hydra:

https://github.com/NixOS/nixpkgs/blob/fdf0c5557eabb4a806859e2dfb796047f27a4178/pkgs/top-level/release-cross.nix#L212

Would you prefer that I change this PR to remove the assertion?  It obstructs attempts to run otherwise-valid builds.

```
$ uname -m
ppc64le

$ nix-build pkgs/top-level/release-cross.nix -A bootstrapTools.mips64el-linux-gnuabi64
error: assertion '((lib).elem (drv).system supportedSystems)' failed

       at /nix/nixpkgs/pkgs/top-level/release-cross.nix:219:7:

          218|     mkBootstrapToolsJob = drv:
          219|       assert lib.elem drv.system supportedSystems;
             |       ^
          220|       hydraJob' (lib.addMetaAttrs { inherit maintainers; } drv);
```
