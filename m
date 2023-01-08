From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: mark binutils-patchelfed
Date: Sun, 08 Jan 2023 08:06:49 +0000
Message-ID: <209600.rc1064098982@nixpkgs.nixlore.dev>
In-Reply-To: <209600.patch.5e8dcde5cc33@nixpkgs.nixlore.dev>
References: <209600@nixpkgs.nixlore.dev> <209600.patch.5e8dcde5cc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209600#discussion_r1064098982
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -332,7 +332,8 @@ in
>          # and that can fail to load.  Therefore we upgrade `ld` to use newer libc;
>          # apparently the interpreter needs to match libc, too.
>          bintools = self.stdenvNoCC.mkDerivation {
> -          inherit (prevStage.bintools.bintools) name;
> +          pname = prevStage.bintools.bintools.pname + "-patchelfed";
> +          inherit (prevStage.bintools.bintools) version;

Looks good. 

`patchelfed` is a bit non-specific if I did not look at the implementation. When I read the description I initially though it's about `bootstrapTools` binutils. Maybe `-relinked-ld`?
