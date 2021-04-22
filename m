From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Generalize builder to any-bsd setup hook
Date: Thu, 22 Apr 2021 09:20:32 +0000
Message-ID: <119916.rc618231115@nixpkgs.nixlore.dev>
In-Reply-To: <119916.patch.82c231d17e51@nixpkgs.nixlore.dev>
References: <119916@nixpkgs.nixlore.dev> <119916.patch.82c231d17e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119916#discussion_r618231115
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -371,8 +401,14 @@ let
> [...]
> -    nativeBuildInputs = [ makeMinimal install mandoc groff nbperf ];
> -    makeFlags = [ "TOOLDIR=$(out)" ];
> +    nativeBuildInputs = [
> +      bsdSetupHook netbsdSetupHook
> +      makeMinimal
> +      install mandoc groff nbperf
> +    ];
> +    makeFlags = defaultMakeFlags ++ [

error: undefined variable 'defaultMakeFlags' at /home/src/nixpkgs/pkgs/os-specific/bsd/netbsd/default.nix:409:17
