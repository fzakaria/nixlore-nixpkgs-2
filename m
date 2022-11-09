From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest: init at 3.3
Date: Wed, 09 Nov 2022 21:36:19 +0000
Message-ID: <198872.rc1018436618@nixpkgs.nixlore.dev>
In-Reply-To: <198872.patch.fc2812a1f8a2@nixpkgs.nixlore.dev>
References: <198872@nixpkgs.nixlore.dev> <198872.patch.fc2812a1f8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198872#discussion_r1018436618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6049,6 +6049,10 @@ self: super: with self; {
>  
>    nessclient = callPackage ../development/python-modules/nessclient { };
>  
> +  nest = toPythonModule(pkgs.nest.override { withPython = true; python3 = python; });
> +
> +  nest-mpi = toPythonModule(pkgs.nest-mpi.override { withPython = true; python3 = python; });

We should only include one. How about nest but with mpi?
