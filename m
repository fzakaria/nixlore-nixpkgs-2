From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Thu, 18 Jan 2024 01:29:10 +0000
Message-ID: <258995.rc1456706244@nixpkgs.nixlore.dev>
In-Reply-To: <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev> <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1456706244
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +        echo Generating custom cursors
> +
> +        rm -r dist
> +        rm -r src/oreo_*
> +        HOME=$TMP
> +        ruby generator/convert.rb
> +        make build
> +      '';

While I appreciate the attempt at making the package more easy to debug, I think the logging is a bit over the top. The user will probably realize whether their custom configuration worked or not based on whether it needs to recompile or not, let alone the resulting derivation. Unsure about the export, but it seemed reasonable?

```suggestion
    buildPhase = ''
      runHook preBuild
      
      ${lib.optionalString (cursorsConf != null) ''
        rm -r {dist,src/oreo_*}
        export HOME=$TMP
        ruby generator/convert.rb
        make build
      ''}
      
      runHook postBuild
    '';
```
