From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 9.8 -> 10.0
Date: Sat, 20 May 2023 13:06:56 +0000
Message-ID: <218014.rc1199609955@nixpkgs.nixlore.dev>
In-Reply-To: <218014.rc1181141753@nixpkgs.nixlore.dev>
References: <218014@nixpkgs.nixlore.dev> <218014.rc1181141753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218014#discussion_r1199609955
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -87,83 +94,93 @@ buildPythonPackage rec {
> [...]
>  
>    propagatedBuildInputs = [
> -    cypari2
> -    jinja2
> -    numpy
> -    pkgconfig
> -    boost
> +    # native dependencies

Technically, this isn't a regression from this PR, as the above changes just split previously-existing dependencies into two categories according to whether they're listed in sagelib's `requirements.txt` or not. Since most of those dependencies are binaries which will be executed at runtime by Sage, a proper split will require a bit of tweaking. I added a TODO and will do it in a follow-up PR.
