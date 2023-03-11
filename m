From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comitium: init at 1.8.1
Date: Sat, 11 Mar 2023 22:25:42 +0000
Message-ID: <162740.rc1133155333@nixpkgs.nixlore.dev>
In-Reply-To: <162740.patch.5b0c78ba8313@nixpkgs.nixlore.dev>
References: <162740@nixpkgs.nixlore.dev> <162740.patch.5b0c78ba8313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162740#discussion_r1133155333
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/comitium/default.nix b/pkgs/applications/networking/feedreaders/comitium/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "0xvnv8wmgpyl16vignnf8mfkah6agc5j83nnz04hk7kk1ai0y5j7";
> +  };
> +
> +  nativeBuildInputs = [ scdoc ];
> +
> +  buildPhase = ''
> +    make COMMIT=tarball
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    make COMMIT=tarball
    runHook postBuild
  '';
```
