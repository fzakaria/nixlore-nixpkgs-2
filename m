From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Fri, 09 Feb 2024 17:55:53 +0000
Message-ID: <214195.rc1484640115@nixpkgs.nixlore.dev>
In-Reply-To: <214195.patch.de542f3d14ce@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.patch.de542f3d14ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1484640115
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # Install binaries
> +    mkdir -p $out/bin
> +    mv SystemView $out/bin

```suggestion
    install -Dm555 SystemView -t $out/bin
```
