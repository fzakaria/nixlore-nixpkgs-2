From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 0.pre+unstable=2021-10-05 -> 0.pre+unstable=2021-10-09
Date: Sat, 09 Oct 2021 18:14:03 +0000
Message-ID: <141120.rc725519221@nixpkgs.nixlore.dev>
In-Reply-To: <141120.patch.882ed22e5cfc@nixpkgs.nixlore.dev>
References: <141120@nixpkgs.nixlore.dev> <141120.patch.882ed22e5cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141120#discussion_r725519221
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -34,11 +34,12 @@ stdenv.mkDerivation rec {
> [...]
> -    makeFlagsArray+=("CC=$CC")
> +  makeFlags = [
> +    "CC=cc"
> +  ];
>  
> -    # inform make we are providing the runtime ourselves
> +  preBuild = ''
> +    # to prevent the impure download of ${cbqn-bytecode-files}

I'd remove / quote the variable interpolation here, otherwise the derivation will depend on on the bytecode files even if they are not needed.
