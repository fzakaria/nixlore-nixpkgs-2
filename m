From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Sat, 31 Dec 2022 00:24:32 +0000
Message-ID: <208379.rc1059554867@nixpkgs.nixlore.dev>
In-Reply-To: <208379.patch.8918dcc7e90e@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev> <208379.patch.8918dcc7e90e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#discussion_r1059554867
X-GitHub-Login: NickCao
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

There's an `isELF` function, but still we need a way to know if it is dynamically linked.
