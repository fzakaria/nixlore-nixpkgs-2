From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Mon, 01 Aug 2022 22:39:14 +0000
Message-ID: <183613.rc934971329@nixpkgs.nixlore.dev>
In-Reply-To: <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r934971329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -10,14 +10,13 @@ in
>    # `pandoc lemmy.md -t docbook --top-level-division=chapter --extract-media=media -f markdown+smart > lemmy.xml`
>    meta.doc = ./lemmy.xml;
>  
> -  options.services.lemmy = {
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "lemmy" "jwtSecretPath" ] "This option is no longer needed, the secret gets generated automatically now.")

```suggestion
    (mkRemovedOptionModule [ "services" "lemmy" "jwtSecretPath" ] "This option is no longer required because the secret gets generated automatically.")
```
