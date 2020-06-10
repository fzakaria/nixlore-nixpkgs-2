From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3blaster: fix build on darwin
Date: Wed, 10 Jun 2020 18:13:29 +0000
Message-ID: <90070.rc438318791@nixpkgs.nixlore.dev>
In-Reply-To: <90070.patch.09cda2de69fd@nixpkgs.nixlore.dev>
References: <90070@nixpkgs.nixlore.dev> <90070.patch.09cda2de69fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90070#discussion_r438318791
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mp3blaster/default.nix b/pkgs/applications/audio/mp3blaster/default.nix
> @@ -17,14 +16,17 @@ stdenv.mkDerivation rec {
>      libvorbis
>    ] ++ stdenv.lib.optional stdenv.isDarwin SDL;
>  
> -  buildFlags = [ "CXXFLAGS=-Wno-narrowing" ];
> +  NIX_CFLAGS_COMPILE = toString ([
> +    "-Wno-narrowing"
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [

Is this not a clang specific problem?

```suggestion
  ] ++ stdenv.lib.optionals stdenv.cc.isClang [
```
