From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Mon, 25 Jul 2022 14:45:53 +0000
Message-ID: <182513.rc928971416@nixpkgs.nixlore.dev>
In-Reply-To: <182513.rc928676778@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev> <182513.rc928676778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#discussion_r928971416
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

Function's main effect is to extend variables used by a `pkgs/build-support/setup-hooks/strip.sh`:
```
      stripDebugList="$stripDebugList ''${hostFiles[*]}"
      stripDebugListTarget="$stripDebugListTarget ''${targetFiles[*]}"
```

Thus subshell would need to be applied selectively on a subset of the function's code.
