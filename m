From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-mod: create fortuneExtensions
Date: Wed, 05 Oct 2022 20:42:24 +0000
Message-ID: <194516.rc988336054@nixpkgs.nixlore.dev>
In-Reply-To: <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
References: <194516@nixpkgs.nixlore.dev> <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194516#discussion_r988336054
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/extensions/blag-fortune.nix b/pkgs/tools/misc/fortune/extensions/blag-fortune.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "b07fb0312f";
> +    sha256 = "sha256-Fi8o+hd2frBXXfzjwiJC7/2ZjdEc8vJbB7bSh9n3Vx0=";
> +  };
> +
> +  # NOTE: this is needed for strfile in installPhase
> +  buildInputs = [ fortune ];
> +
> +  installPhase = ''

If you redefine phases, you should also add `runHook`s to it, for instance for the `installPhase` it should be:
```
runHook preInstall

# Do stuff.

runHook postInstall
```
