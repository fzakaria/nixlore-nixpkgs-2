From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoc: 0.8.0 -> 0.9.0, patch for wlroots 0.14
Date: Sat, 30 Oct 2021 01:09:41 +0000
Message-ID: <143785.rc739589938@nixpkgs.nixlore.dev>
In-Reply-To: <143785.patch.8325ff54d5db@nixpkgs.nixlore.dev>
References: <143785@nixpkgs.nixlore.dev> <143785.patch.8325ff54d5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143785#discussion_r739589938
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -15,36 +15,53 @@
> [...]
> -  phocWlroots = wlroots.overrideAttrs (old: {
> -    patches = (old.patches or []) ++ [
> -      # Temporary fix. Upstream report: https://source.puri.sm/Librem5/phosh/-/issues/422
> -      (fetchpatch {
> -        name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
> -        url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/78fde4aaf1a74eb13a3f083cb6dfb29f578c3265/community/wlroots/0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
> -        sha256 = "1zjn7mwdj21z0jsc2mz90cnrzk97yqkiq58qqgpjav4h4dgpfb38";
> -      })

This patch is still needed, along with another revert (haven't tested). See [the commit history](https://source.puri.sm/Librem5/wlroots/-/commits/2fce64d30d378d7009a5770b2472231a0e535ada/) of the forked version they are pinning onto.
