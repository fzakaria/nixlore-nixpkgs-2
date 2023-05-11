From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: updates and a bugfix
Date: Thu, 11 May 2023 20:50:42 +0000
Message-ID: <231146.rc1191676868@nixpkgs.nixlore.dev>
In-Reply-To: <231146.rc1190384823@nixpkgs.nixlore.dev>
References: <231146@nixpkgs.nixlore.dev> <231146.rc1190384823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231146#discussion_r1191676868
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

Thanks for the explanation of `.env`, makes sense now.

> This was the idea all along. I didn't understand why you tried to decouple it from the build phase in the inferior Bash level and exposed it to Nix level.

It was already appended to `makeFlags` and I tried to keep things as they were.

Anyway, now that we both agreed I moved it to `buildFlags` instead.
