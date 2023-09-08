From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexo-cli: init at 4.3.1
Date: Fri, 08 Sep 2023 20:17:13 +0000
Message-ID: <254070.rc1320302420@nixpkgs.nixlore.dev>
In-Reply-To: <254070.patch.d466c2d924a8@nixpkgs.nixlore.dev>
References: <254070@nixpkgs.nixlore.dev> <254070.patch.d466c2d924a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254070#discussion_r1320302420
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hexo-cli/default.nix b/pkgs/development/tools/hexo-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-VCHG1YMPRwEBbwgscSv6V+fTNVRpsCxWeyO8co4Zy6k=";
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r bin/ dist/ node_modules/ package.json $out/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out
    cp -r bin/ dist/ node_modules/ package.json $out/
    
    runHook postInstall
  '';
```
