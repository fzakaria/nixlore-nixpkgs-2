From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Thu, 18 Jan 2024 01:23:22 +0000
Message-ID: <258995.rc1456703216@nixpkgs.nixlore.dev>
In-Reply-To: <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev> <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1456703216
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      if (cursorsConf != null)
> +      then ''
> +        echo "${cursorsConf}" > ./cursors.conf
> +        echo "--- Start cursors.conf ---"
> +        cat ./cursors.conf
> +        echo "--- End cursors.conf ---"
> +      ''
> +      else "";

See earlier suggestion about `newCursorsConf`

```suggestion
    configurePhase = ''
      runHook preConfigure
      
      ${lib.optionalString (cursorsConf != null) ''
        cp ${newCursorsConf} cursors.conf
      ''}
      
			runHook postConfigure
    '';
```
