From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Sat, 31 Dec 2022 08:25:41 +0000
Message-ID: <208379.rc1059609614@nixpkgs.nixlore.dev>
In-Reply-To: <208379.rc1059554867@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev> <208379.rc1059554867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#discussion_r1059609614
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  # Need to install before building
> +  dontInstall = true;
> +
> +  # Patch interpreter of bundled binary files
> +  postFixup = if isJuliaArtifact  then ''
> +    if [[ -d "$out"/share/julia/artifacts/${attrs.juliaPath}/bin ]]; then
> +      for fn in $(echo $out/share/julia/artifacts/${attrs.juliaPath}/bin/*); do
> +        if [[ $(file $fn) =~ .*[[:space:]]+ELF[[:space:]]+.*[[:space:]]+dynamically[[:space:]]linked,[[:space:]]interpreter ]]; then

`patchelf` gives an error if you try to change the interpreter of a statically linked binary. Isn't better to make a more accurate selection of files than to ignore errors?
