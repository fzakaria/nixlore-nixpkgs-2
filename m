From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] femtolisp: init at 2023-07-12
Date: Thu, 13 Jul 2023 03:07:01 +0000
Message-ID: <243160.rc1261926710@nixpkgs.nixlore.dev>
In-Reply-To: <243160.patch.7f150e001643@nixpkgs.nixlore.dev>
References: <243160@nixpkgs.nixlore.dev> <243160.patch.7f150e001643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243160#discussion_r1261926710
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/femtolisp/default.nix b/pkgs/development/interpreters/femtolisp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +  passthru.updateScript = unstableGitUpdater { };
> +  installPhase = ''
> +    install -Dm755 -t $out/bin/ flisp
> +  '';

```suggestion
  strictDeps = true;
  
  enableParallelBuilding = true;
  
  installPhase = ''
    runHook preInstall
    
    install -Dm755 -t $out/bin/ flisp
    
    runHook postInstall
  '';

  passthru.updateScript = unstableGitUpdater { };
```
