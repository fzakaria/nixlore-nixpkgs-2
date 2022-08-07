From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvimpager: unbreak darwin
Date: Sun, 07 Aug 2022 20:04:56 +0000
Message-ID: <185500.rc939716237@nixpkgs.nixlore.dev>
In-Reply-To: <185500@nixpkgs.nixlore.dev>
References: <185500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185500#discussion_r939716237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -29,15 +29,19 @@ stdenv.mkDerivation rec {
> [...]
>    checkPhase = ''
>      runHook preCheck
> -    script -c "busted --lpath './?.lua' test"
> +  '' + (
> +  if !stdenv.isDarwin then ''
> +    ${unixtools.script}/bin/script -c "busted --lpath './?.lua' test"
> +  '' else ''
> +    ${unixtools.script}/bin/script "busted --lpath './?.lua' test"

```suggestion
    script -c "busted --lpath './?.lua' test"
  '' else ''
    script "busted --lpath './?.lua' test"
```
