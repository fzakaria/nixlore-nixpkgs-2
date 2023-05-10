From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: updates and a bugfix
Date: Wed, 10 May 2023 20:53:21 +0000
Message-ID: <231146.rc1190384823@nixpkgs.nixlore.dev>
In-Reply-To: <231146.patch.982f8d5ceb1f@nixpkgs.nixlore.dev>
References: <231146@nixpkgs.nixlore.dev> <231146.patch.982f8d5ceb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231146#discussion_r1190384823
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

```suggestion
    "env.REPLXX=${if enableReplxx then "1" else "0"}"
```
