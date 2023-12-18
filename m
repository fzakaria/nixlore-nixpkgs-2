From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Mon, 18 Dec 2023 07:28:52 +0000
Message-ID: <258684.rc1429595741@nixpkgs.nixlore.dev>
In-Reply-To: <258684.rc1413063588@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.rc1413063588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1429595741
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -23,19 +27,44 @@ python3Packages.buildPythonPackage rec {
>        inherit version;
>      })
>  
> +     # patch to prevent update
> +    ./prevent-update.patch
> +

What I mean is that there is no need to move this patch before `./prevent-install-and-copy.patch`.
Please leave it where it was initially.
This PR should only contain the changes relevant for the update, nothing else.
