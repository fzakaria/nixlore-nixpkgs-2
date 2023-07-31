From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Mon, 31 Jul 2023 23:57:27 +0000
Message-ID: <244591.rc1279988069@nixpkgs.nixlore.dev>
In-Reply-To: <244591.patch.db262d35698b@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev> <244591.patch.db262d35698b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#discussion_r1279988069
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -102,14 +102,11 @@ let
> [...]
> -
>        # Check that every extension has a unqiue .name attribute
>        # and an extid attribute
>        extensions = if nameArray != (lib.unique nameArray) then
>          throw "Firefox addon name needs to be unique"
> -      else if requiresSigning && !lib.hasSuffix "esr" browser.name then
> +      else if browser.requireSigning && !lib.hasSuffix "esr" browser.name then
>          throw "Nix addons are only supported without signature enforcement (eg. Firefox ESR)"

This won't hold true anymore with the end of life of the 102 ESR series, so we might as well improve that statement now.

```suggestion
        throw "Nix addons are only supported without signature enforcement (Librewolf or Firefox Developer Edition)"
```
