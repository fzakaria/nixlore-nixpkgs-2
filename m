From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recyclarr: init at 5.1.0
Date: Wed, 28 Jun 2023 21:34:10 +0000
Message-ID: <240119.rc1245794322@nixpkgs.nixlore.dev>
In-Reply-To: <240119.patch.26f2e8922c52@nixpkgs.nixlore.dev>
References: <240119@nixpkgs.nixlore.dev> <240119.patch.26f2e8922c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240119#discussion_r1245794322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/recyclarr \
> +        --prefix PATH : ${lib.makeBinPath [git]} \
> +        --prefix ${libPath}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ git ]} \
      --prefix ${libPath}
```
we use 2 spaces in nix files
