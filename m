From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Thu, 27 May 2021 07:19:49 +0000
Message-ID: <124299.rc640352048@nixpkgs.nixlore.dev>
In-Reply-To: <124299.rc640247205@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.rc640247205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r640352048
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librttopo/default.nix b/pkgs/development/libraries/librttopo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "librttopo";
> +  version = "1.1.0";
> +
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchFromGitHub {
> +    githubBase = "git.osgeo.org/gitea";

Yes, it's compatible.
I could add
```
fetchFromGitea = { domain, ... }@args: fetchFromGitHub (args // { githubBase = domain; })
```
