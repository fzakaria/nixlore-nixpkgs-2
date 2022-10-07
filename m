From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 18:29:09 +0000
Message-ID: <194634.rc990397994@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990348787@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990348787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990397994
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
> @@ -58,7 +58,11 @@ in stdenv.mkDerivation (rec {
>  
>    propagatedBuildInputs = [ ncurses zlib ];
>  
> -  checkInputs = [ which ];
> +  checkInputs = [
> +    which
> +    python3.pkgs.psutil # !!! lit still doesn't seem to find this; leads to some

oh whoops; I thought the `python3` setup hook handled adding this to the python path

I'll give this a go, thanks

---

(resolved in https://github.com/NixOS/nixpkgs/pull/194634/commits/9319ef9abc7cc293347870a0b0752fdf11d8ba25)
