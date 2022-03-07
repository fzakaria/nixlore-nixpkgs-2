From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Mon, 07 Mar 2022 16:47:39 +0000
Message-ID: <162093.rc820897493@nixpkgs.nixlore.dev>
In-Reply-To: <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r820897493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,82 +1,102 @@
> [...]
> +  doCheck = enableTests;
> +  checkInputs = lib.optionals (enableTests) [ cunit tzdata ];
> +  preCheck = lib.optionalString (enableTests) ''
> +    export TZDIR=${tzdata}/share/zoneinfo
> +  '';
>  
> -  preInstall = optionalString enablePython ''
> +  preInstall = lib.optionalString (enablePython) ''

```suggestion
  preInstall = lib.optionalString enablePython ''
```
Those are optional and where not there before. Same for probably most others.
