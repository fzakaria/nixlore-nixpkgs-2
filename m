From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Wed, 23 Aug 2023 18:35:59 +0000
Message-ID: <250416.rc1303401927@nixpkgs.nixlore.dev>
In-Reply-To: <250416.patch.9cfec41cf1ba@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev> <250416.patch.9cfec41cf1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#discussion_r1303401927
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -90,11 +90,12 @@ core = stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      pkg-config
> -  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform && self.bin.core ? __spliced) [

@apfelkuchen6 this was causing infinite recursion when evaluating the splice `hostHost`, because in that case the build `self.bin.core` would be the same as the host `self.bin.core`, regardless of the true `buildPlatform` and `hostPlaftorm`. Conveniently, `__spliced` is not generated in `hostHost`, hence the `? __spliced` guard.

I don't think I have seen this pattern anywhere. Is there a more idiomatic way to address the issue?

(This is an academic issue as we would never evaluate `hostHost` in the actual build, it was just annoying for debugging.)
