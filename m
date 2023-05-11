From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: updates and a bugfix
Date: Thu, 11 May 2023 16:23:57 +0000
Message-ID: <231146.rc1191426145@nixpkgs.nixlore.dev>
In-Reply-To: <231146.rc1190384823@nixpkgs.nixlore.dev>
References: <231146@nixpkgs.nixlore.dev> <231146.rc1190384823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231146#discussion_r1191426145
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -50,8 +50,8 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "CC=${stdenv.cc.targetPrefix}cc"
> -  ]
> -  ++ lib.optional enableReplxx "REPLXX=1";
> +    "REPLXX=${if enableReplxx then "1" else "0"}"

> What effect does adding `env.` prefix do?
>

It aggregates in  (Python-esque) dictionary called `env` all the "environment variables" used by the expression.

It is a bit mysterious because Nix will expose all those vars to the phases even without explicit `env.` prefixing.

However, it is helpful to delineate this boundary between Nix language and the inferior (bourne-like?) shell.

E.g. some variables like `dontConfigure` are related to Nixpkgs only, whereas others like `env.NIX_CFLAGS_COMPILE` are read by the C compiler wrapper.

> Now that you pointed it out, I noted the makefile also allows this as a makefile variable. 

This was the idea all along. I didn't understand why you tried to decouple it from the build phase in the inferior Bash level and exposed it to Nix level.

However, given that you said it helped fix a bug, I took it as granted.

> I think it would be more clean to have it in `buildFlags` without the `env.` prefix, do you agree?

Yes!
