From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc-gitology: init at unstable-2023-06-22
Date: Wed, 20 Nov 2024 07:58:43 +0000
Message-ID: <252010.rc1849791152@nixpkgs.nixlore.dev>
In-Reply-To: <252010.patch.81909529585a@nixpkgs.nixlore.dev>
References: <252010@nixpkgs.nixlore.dev> <252010.patch.81909529585a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252010#discussion_r1849791152
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misc-gitology/package.nix b/pkgs/by-name/mi/misc-gitology/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    find . \
> +      -type f \
> +      -executable \
> +      -maxdepth 1 \
> +      -exec install --target-directory=$out/bin/ {} +
> +  '';

```suggestion
    runHook postInstall
  '';
```
