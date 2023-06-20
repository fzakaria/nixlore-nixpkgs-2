From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 20 Jun 2023 09:44:39 +0000
Message-ID: <225513.rc1235017201@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1235017201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/depot.nix b/pkgs/development/julia-modules/depot.nix
> @@ -15,7 +17,7 @@
>  }:
>  
>  runCommand "julia-depot" {
> -    buildInputs = [curl julia (python3.withPackages (ps: with ps; [pyyaml]))] ++ extraLibs;
> +    buildInputs = [curl git julia (python3.withPackages (ps: with ps; [pyyaml]))] ++ extraLibs;

Shouldn't this be nativeBuildInputs?
