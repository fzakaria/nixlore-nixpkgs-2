From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Mon, 25 Jul 2022 09:46:37 +0000
Message-ID: <182513.rc928676778@nixpkgs.nixlore.dev>
In-Reply-To: <182513.patch.eece5d0dc0bb@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev> <182513.patch.eece5d0dc0bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#discussion_r928676778
X-GitHub-Login: SuperSandro2000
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

Did you put this into a function so that it can be re-used later in some other phase? If so I think we should use a hook instead.
