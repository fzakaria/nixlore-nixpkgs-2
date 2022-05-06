From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.platformdirs: 2.5.1 -> 2.5.2
Date: Fri, 06 May 2022 01:49:09 +0000
Message-ID: <169926.rc866434262@nixpkgs.nixlore.dev>
In-Reply-To: <169926.rc856932755@nixpkgs.nixlore.dev>
References: <169926@nixpkgs.nixlore.dev> <169926.rc856932755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169926#discussion_r866434262
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
> @@ -1,32 +1,29 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-z6WIwTWLlc/chNRxt3dqqa/IxYj1BBTcQ6OcfliHrvA=";
> +  src = fetchPypi {

Based on dependencies, hatch-vcs appears to wrap setuptools-scm, I'm wondering if the version pretend variable might still continue to work, or maybe the variable is called differently?
