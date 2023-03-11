From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comitium: init at 1.8.1
Date: Sat, 11 Mar 2023 22:26:04 +0000
Message-ID: <162740.rc1133155369@nixpkgs.nixlore.dev>
In-Reply-To: <162740.patch.5b0c78ba8313@nixpkgs.nixlore.dev>
References: <162740@nixpkgs.nixlore.dev> <162740.patch.5b0c78ba8313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162740#discussion_r1133155369
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/comitium/default.nix b/pkgs/applications/networking/feedreaders/comitium/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildPhase = ''
> +    make COMMIT=tarball
> +  '';
> +
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    make PREFIX=$out install
    runHook postInstall
  '';
```
