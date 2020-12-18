From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsm-client package: broken on 20.09 due to "patchelf: unsupported overlap of SHT_NOTE and PT_NOTE"
Date: Fri, 18 Dec 2020 10:37:39 +0000
Message-ID: <106257.c748013158@nixpkgs.nixlore.dev>
In-Reply-To: <106257@nixpkgs.nixlore.dev>
References: <106257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106257#issuecomment-748013158
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried to get it to work with this overlay, but failed:
> 
> ```nix
> nixpkgs.config.overlays = [ (self: super: {
>   patchelf = super.patchelf.overrideAttrs (oldAttrs: {
>     patches = [(fetchpatch {
>       name = "PR230-fix-false-alarm-for-non-overlapping-sections.patch";
>       url = "https://raw.githubusercontent.com/Yarny0/nixpkgs/f9d5e1c8278cbd05148859b05016c01889351c59/pkgs/development/tools/misc/pa    tchelf/PR230-fix-false-alarm-for-non-overlapping-sections.patch";
>       sha256 = "1l69grlij1ycqacf0lgka8dq14wdi49wn173hrw2vw18n8rz4md1";
>     })];
>   });
> })];
> ```
> 
> The error message from tsm building stays the same, but probably the patch is just not really applied / a vanilla patchelf version is actually used, due to the bootstrapping role it plays in the build process. :/

I'm not sure if `nixpkgs.config.overlays` does anything at all.  If you use `nixpkgs.overlays` instead, it does hav an effect: It complains about infinite recursion.  The reason is that `patchelf` is a dependency of `fetchpatch` (see the discussion in https://github.com/NixOS/nixpkgs/pull/106340 for details.  Maybe this can be work-arounded by using `super.fetchpatch` or `self.fetchpatch` -- I didn't test that.

You can also work around that by adding the patch file directly into your nixos configuration, but since `patchelf` is a dependency of the `stdenv`, `nixos-rebuild` will rebuild almost all packages locally then.

I guess there is no way around: You need to add an overlay that essentially replaces the build script of `tsm-client` with the one in my test recipe.  This ensures the modified `patchelf` is *only* used in the `tsm-client` build.
