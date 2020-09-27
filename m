From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 04:04:08 +0000
Message-ID: <98598.rc495525089@nixpkgs.nixlore.dev>
In-Reply-To: <98598.patch.4646ca81d285@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.patch.4646ca81d285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495525089
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,105 @@
> [...]
> +  };
> +  ponygbenchmark = fetchurl {
> +    url = https://github.com/google/benchmark/archive/v1.5.0.tar.gz;
> +    sha256 = "06i2cr4rj126m1zfz0x1rbxv1mw1l7a11mzal5kqk56cdrdicsiw";
> +    name = "v1.5.0.tar.gz";
> +  };
> +
> +  buildInputs = [ llvm makeWrapper which libxml2 cmake z3 ];

The comment above implies that we can do
```suggestion
  buildInputs = [ /* llvm */ makeWrapper which libxml2 cmake z3 ];
```
