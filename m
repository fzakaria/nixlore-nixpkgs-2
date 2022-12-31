From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Sat, 31 Dec 2022 08:27:42 +0000
Message-ID: <208379.rc1059609926@nixpkgs.nixlore.dev>
In-Reply-To: <208379.rc1059554867@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev> <208379.rc1059554867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#discussion_r1059609926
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

No harm is done apart from spamming the log: https://github.com/NixOS/nixpkgs/blob/9269a0e15385ce1a1b007b3c901499eb499549cc/pkgs/development/tools/misc/patchelf/setup-hook.sh#L18
