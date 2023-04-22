From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Sat, 22 Apr 2023 08:53:55 +0000
Message-ID: <225963.c1518567783@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1518567783
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This diff works for me:
> 
> ```diff
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -186,3 +186,3 @@
>      name = "auto-patchelf-hook";
> -    propagatedBuildInputs = [ bintools ];
> +    propagatedBuildInputs = [ bintools (stdenv.cc.cc.libgcc or null) ];
>      substitutions = {
> ```
> 
> but I'm not very sure about it. I mean, e.g. people may get burned in case they use a different stdenv for that derivation.

FYI it should be in `depsTargetTargetPropagated` https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook
