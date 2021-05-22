From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extend writeShellScript and friends
Date: Sat, 22 May 2021 21:42:20 +0000
Message-ID: <123608.rc637453875@nixpkgs.nixlore.dev>
In-Reply-To: <123608.rc637453246@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev> <123608.rc637453246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608#discussion_r637453875
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -1,5 +1,31 @@
> [...]
> +  bash = { 
> +    preamble = "#!${lib.getBin bash}/bin/bash"; 
> +    checkPhase = ''
> +      ${lib.getBin bash}/bin/bash -n $out
> +    '';
> +  };
> +  zsh = { 
> +    preamble = "#!${lib.getBin zsh}/bin/zsh";

Note, my idea with the `{}` is that it would allow whatever customization that may be necessary, e.g.,

```nix
pkgs.zsh.writeProgram "foo" { executable = false; } ''
  echo hello world
''
```
