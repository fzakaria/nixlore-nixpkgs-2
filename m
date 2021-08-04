From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsum: init
Date: Wed, 04 Aug 2021 22:43:18 +0000
Message-ID: <132626.rc683007324@nixpkgs.nixlore.dev>
In-Reply-To: <132626.patch.5dde5ea73e53@nixpkgs.nixlore.dev>
References: <132626@nixpkgs.nixlore.dev> <132626.patch.5dde5ea73e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132626#discussion_r683007324
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/tarsum.nix b/pkgs/build-support/docker/tarsum.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp tarsum $out/bin/
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru = {
    tests = {
      dockerTools = nixosTests.docker-tools;
    };
  };

```
