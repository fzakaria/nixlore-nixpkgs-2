From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Fri, 21 May 2021 22:52:41 +0000
Message-ID: <123930.rc637283080@nixpkgs.nixlore.dev>
In-Reply-To: <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637283080
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -163,15 +161,11 @@ stdenv.mkDerivation rec {
> [...]
> -    wrapProgram "$out/bin/ardour6" \
> -      --prefix PATH : "${lib.makeBinPath [ harvid xjadeo ]}"
>    '';
>  
>    LINKFLAGS = "-lpthread";
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

Running `nix-build -A ardour` produces the following warning:

```
[mindtree@mindtree:~/programming/nix/nixpkgs]$ nix-build -A ardour                                                                                             
trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
```
