From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: ffmpeg_3 -> ffmpeg
Date: Tue, 27 Apr 2021 11:42:01 +0000
Message-ID: <120837.rc621127529@nixpkgs.nixlore.dev>
In-Reply-To: <120837.patch.da549a5da365@nixpkgs.nixlore.dev>
References: <120837@nixpkgs.nixlore.dev> <120837.patch.da549a5da365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120837#discussion_r621127529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
> @@ -31,22 +51,25 @@ assert withReplaygain -> withTaglib;
> [...]
> +
> +  fstats = x:
> +    map (fstat x);
>  
>    withUdisks = (withTaglib && withDevices);
>  
> -  perl' = perl.withPackages (ppkgs: [ ppkgs.URI ]);
> +  perl' = perl.withPackages (ppkgs: with ppkgs; [ URI ]);

```suggestion
  perl' = perl.withPackages (ps: with ps; [ URI ]);
```
