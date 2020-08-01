From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Sat, 01 Aug 2020 19:18:40 +0000
Message-ID: <94442.rc463991629@nixpkgs.nixlore.dev>
In-Reply-To: <94442.patch.dca51dc3fd6c@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev> <94442.patch.dca51dc3fd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r463991629
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -153,6 +153,8 @@ in
>  
>    buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
>  
> +  buildFHSUserEnvBw = callPackage ../build-support/build-fhs-userenv-bw { };

If we are going for a new name, maybe we can find something that sounds less obscure.
I feel like adding a `Bw` suffix makes it a bit worse. On the other hand we could also just introduce this a new version of buildFHSUserEnv i.e. buildFHSUserEnv_2 or buildFHSUserEnv2. At some point we should drop the old version.
