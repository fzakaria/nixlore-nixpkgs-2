From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 23:24:34 +0000
Message-ID: <209063.rc1062977802@nixpkgs.nixlore.dev>
In-Reply-To: <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1062977802
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -284,21 +282,63 @@ in
> [...]
> +        patchelf perl texinfo xz;
> +
> +      ${localSystem.libc} = getLibc prevStage;
> +
> +      gcc-unwrapped =
> +        let makeStaticLibrariesAndMark = pkg:
> +              lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
> +                .overrideAttrs (a: { pname = "${a.pname}-stage2"; });

I'm seeing a whole lot of packages being rebuilt an extra time with this PR -- `binutils`, `gettext`, and others.

Please mark the extra builds with `-stageX` in their `pname` like above so we can tell them apart, and so we can understand the rebuild impact of this PR.  Right now we don't have a good handle on it.

For example:

```shell
# before this PR
$ nix-store -q --requisites $(nix-instantiate . -A stdenv --argstr system powerpc64le-linux) | grep binutils-2.39.drv | wc -l
3
# with this PR
$ nix-store -q --requisites $(nix-instantiate . -A stdenv --argstr system powerpc64le-linux) | grep binutils-2.39.drv | wc -l
4
```
