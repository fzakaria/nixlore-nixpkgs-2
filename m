From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: set meta.mainProgram
Date: Mon, 25 Jul 2022 13:44:07 +0000
Message-ID: <182816.rc928901879@nixpkgs.nixlore.dev>
In-Reply-To: <182816.patch.1539747c7ebd@nixpkgs.nixlore.dev>
References: <182816@nixpkgs.nixlore.dev> <182816.patch.1539747c7ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182816#discussion_r928901879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -41,7 +41,10 @@ let
>  
>      buildInputs = buildInputs ++ lib.optional (scripts != []) makeWrapper;
>  
> -    meta = { platforms = ruby.meta.platforms; } // meta;
> +    meta = {
> +      mainProgram = pname;
> +      platforms = ruby.meta.platforms;

```suggestion
      inherit (ruby.meta) platforms;
```
