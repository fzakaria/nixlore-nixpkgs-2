From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 06 Oct 2023 11:41:39 +0000
Message-ID: <257780.rc1348611930@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1348611930
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,268 @@
> [...]
> +    for program in $out/bin/blender $out/bin/.blender-wrapped; do
> +      isELF "$program" || continue
> +      addOpenGLRunpath "$program"
> +    done
> +  '';
> +
> +  passthru = {
> +    inherit python isLTS pythonPackages withPackages;

@lucasew like this with `pythonPackages`? it passes through the specific `pythonPackages` that it uses, in this case an alias to `python310Packages`
