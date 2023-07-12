From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.31 -> 1.32
Date: Wed, 12 Jul 2023 16:57:49 +0000
Message-ID: <243095.rc1261463413@nixpkgs.nixlore.dev>
In-Reply-To: <243095.patch.7247d3fe7c4f@nixpkgs.nixlore.dev>
References: <243095@nixpkgs.nixlore.dev> <243095.patch.7247d3fe7c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243095#discussion_r1261463413
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
> @@ -6,14 +6,14 @@
> [...]
>    # https://gitlab.freedesktop.org/wayland/wayland-protocols/-/issues/48
>    doCheck = stdenv.hostPlatform == stdenv.buildPlatform && stdenv.targetPlatform.linker == "bfd" && wayland.withLibraries;
>  
>    src = fetchurl {
>      url = "https://gitlab.freedesktop.org/wayland/${pname}/-/releases/${version}/downloads/${pname}-${version}.tar.xz";
> -    hash = "sha256-oH+nIu2HZ27AINhncUvJovJMRk2nORLzlwbu71IZ4jg=";
> +    hash = "sha256-dFl5nTQMgpa2le+FfAfd7yTFoJsJq2p097kmQNKxuhE=";
>    };

Why not use `fetchFromGitLab`?
```nix
{ fetchFromGitLab }: 
{
	src = fetchFromGitLab {
    	domain = "gitlab.freedesktop.org";
    	owner = "wayland";
    	repo = "wayland-protocols";
    	rev = version;
    	hash = "sha256-ljMcY59iOdGYeToadCuQ3t0lrBnsBdot+NiT6e+JJ04=";
  	};
 }
```
