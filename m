From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest: init at 3.3
Date: Thu, 10 Nov 2022 01:21:45 +0000
Message-ID: <198872.rc1018562741@nixpkgs.nixlore.dev>
In-Reply-To: <198872.rc1018436618@nixpkgs.nixlore.dev>
References: <198872@nixpkgs.nixlore.dev> <198872.rc1018436618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198872#discussion_r1018562741
X-GitHub-Login: jiegec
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

Nice catch. Done in the new commit.
