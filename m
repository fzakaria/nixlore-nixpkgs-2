From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: rework runCommand' into runCommandWith && expose
Date: Thu, 11 Mar 2021 22:14:28 +0000
Message-ID: <114694.rc592759981@nixpkgs.nixlore.dev>
In-Reply-To: <114694.rc592758347@nixpkgs.nixlore.dev>
References: <114694@nixpkgs.nixlore.dev> <114694.rc592758347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114694#discussion_r592759981
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -43,13 +27,60 @@ rec {
> [...]
> +    inherit name;
> +    derivationArgs = env;
> +  };
>  
> -  runCommandCC = runCommand' false stdenv;
> +  runCommandCC = name: env: runCommandWith {
> +    runLocal = false;
> +    inherit stdenv;

It's a shame can't have `pkgs` as an argument to this file, really.
