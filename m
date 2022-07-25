From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Mon, 25 Jul 2022 10:03:34 +0000
Message-ID: <182513.rc928692285@nixpkgs.nixlore.dev>
In-Reply-To: <182513.rc928676778@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev> <182513.rc928676778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#discussion_r928692285
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/strip-attributes.nix b/pkgs/development/compilers/gcc/common/strip-attributes.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # The rest of stripDebugList{Host,Target} will be populated in
> +  # postInstall.
> +  stripDebugList = [ "bin" "libexec" ];
> +  stripDebugListTarget = [ stdenv.targetPlatform.config ];
> +
> +  preFixup = ''
> +    # Populate most delicated lib/ part of stripDebugList{,Target}
> +    updateDebugListPaths() {

The function should be used only here. I used function only for `local oldOpts="$(shopt -p nullglob)"` variable scoping.
