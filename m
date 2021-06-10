From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] whitesur-icon-theme: init at 2021-05-20
Date: Thu, 10 Jun 2021 18:44:18 +0000
Message-ID: <126491.rc649436238@nixpkgs.nixlore.dev>
In-Reply-To: <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
References: <126491@nixpkgs.nixlore.dev> <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126491#discussion_r649436238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/share/icons/WhiteSur-dark/status
> +    cp -r ./{COPYING,AUTHORS}                                                   $out/share/icons/WhiteSur-dark
> +    cp -r src/index.theme                                                       $out/share/icons/WhiteSur-dark
> +    cp -r src/{actions,animations,apps,categories,devices,emblems,mimes,places} $out/share/icons/WhiteSur-dark
> +    cp -r src/status/{16,22,24,32,symbolic}                                     $out/share/icons/WhiteSur-dark/status
> +    cp -r links/{actions,apps,categories,devices,emblems,mimes,places,status}   $out/share/icons/WhiteSur-dark

```suggestion
    cp -r src/status/{16,22,24,32,symbolic} $out/share/icons/WhiteSur-dark/status
    cp -r ./{COPYING,AUTHORS} $out/share/icons/WhiteSur-dark src/index.theme $out/share/icons/WhiteSur-dark src/{actions,animations,apps,categories,devices,emblems,mimes,places} links/{actions,apps,categories,devices,emblems,mimes,places,status} $out/share/icons/WhiteSur-dark
```

can we simplify the second with a wildcard?
