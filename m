From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix stagesNative
Date: Sun, 02 Jul 2023 09:11:35 +0000
Message-ID: <241025.rc1249375213@nixpkgs.nixlore.dev>
In-Reply-To: <241025.patch.f829b240458b@nixpkgs.nixlore.dev>
References: <241025@nixpkgs.nixlore.dev> <241025.patch.f829b240458b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241025#discussion_r1249375213
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/intepreter.nix b/pkgs/development/interpreters/perl/intepreter.nix
> @@ -195,9 +195,11 @@ stdenv.mkDerivation (rec {
>        substituteInPlace "$out"/lib/perl5/*/*/Config_heavy.pl \
>          --replace "${libcInc}" /no-such-path \
>          --replace "${
> -            if stdenv.hasCC then stdenv.cc.cc else "/no-such-path"
> +            if stdenv.hasCC then stdenv.cc else "/no-such-path"

These changes are unrelated to the infinite recursion, but are the next thing that breaks, because `stdenv.hasCC` guarantees `stdenv.cc` is not null, but doesn't guarantee anything about `stdenv.cc.cc`.
