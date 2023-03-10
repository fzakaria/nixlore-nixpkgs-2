From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Fri, 10 Mar 2023 10:41:12 +0000
Message-ID: <215728.rc1132217156@nixpkgs.nixlore.dev>
In-Reply-To: <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1132217156
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    longDescription = ''
> +      Geogram contains the main results in Geometry Processing from the former ALICE Inria project,
> +      that is, more than 30 research articles published in ACM SIGGRAPH, ACM Transactions on Graphics,
> +      Symposium on Geometry Processing and Eurographics.
> +    '';
> +    homepage = "https://github.com/BrunoLevy/geogram";
> +    license = lib.licenses.bsd3;
> +    # Broken on aarch64-linux as of version 1.8.3

```suggestion
    # Broken on aarch64-linux as of version 1.8.3
    broken = stdenv.isLinux && stdenv.isAarch64;
```

this would be better, so the metadata contains that it's broken

can you create an upstream bug about the issue and link it?
