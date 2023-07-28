From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Fri, 28 Jul 2023 19:52:40 +0000
Message-ID: <245789.rc1278026349@nixpkgs.nixlore.dev>
In-Reply-To: <245789.patch.03e72e46cbbd@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.patch.03e72e46cbbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1278026349
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
> @@ -1,14 +1,33 @@
> [...]
> -    # TODO: support multiple outputs
> -    for file in $(find ${out,lib,bin} -type f); do
> -        addOpenGLRunpath $file
> +autoAddOpenGLRunpathPhase() (
> +  containsAny() {
> +    local haystack="$1"; shift;
> +    for needle in "$@"; do
> +      if [[ $haystack == *"$needle"* ]]; then

```suggestion
      if [[ "$haystack" == *"$needle"* ]]; then
```

Nit: we can quote `haystack` here, correct? Within `[[ ]]` word-splitting and path expansion doesn't occur?
