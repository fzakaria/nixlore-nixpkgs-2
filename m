From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnethack: 5.2.0 -> 5.3.2
Date: Sun, 13 Sep 2020 04:47:21 +0000
Message-ID: <97595.rc487480815@nixpkgs.nixlore.dev>
In-Reply-To: <97595.patch.fe4b357d496c@nixpkgs.nixlore.dev>
References: <97595@nixpkgs.nixlore.dev> <97595.patch.fe4b357d496c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97595#discussion_r487480815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unnethack/default.nix b/pkgs/games/unnethack/default.nix
> @@ -22,6 +24,13 @@ stdenv.mkDerivation rec {
>                     ];
>  
>    makeFlags = [ "GAMEPERM=744" ];
> +  patches = [
> +    (fetchpatch {

usually with patches, there's a comment on why it's necessary, and when it can be removed
```suggestion
  patches = [
    # fix regression with bison, merged in master
    (fetchpatch {
```
