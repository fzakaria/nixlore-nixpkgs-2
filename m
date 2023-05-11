From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: updates and a bugfix
Date: Thu, 11 May 2023 11:13:32 +0000
Message-ID: <231146.rc1191010993@nixpkgs.nixlore.dev>
In-Reply-To: <231146.rc1190384823@nixpkgs.nixlore.dev>
References: <231146@nixpkgs.nixlore.dev> <231146.rc1190384823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231146#discussion_r1191010993
X-GitHub-Login: Detegr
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

What effect does adding `env.` prefix do?

Now that you pointed it out, I noted the makefile also allows this as a makefile variable. I think it would be more clean to have it in `buildFlags` without the `env.` prefix, do you agree?
