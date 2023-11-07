From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Tue, 07 Nov 2023 15:22:20 +0000
Message-ID: <244591.rc1385096739@nixpkgs.nixlore.dev>
In-Reply-To: <244591.patch.db262d35698b@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev> <244591.patch.db262d35698b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#discussion_r1385096739
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -102,15 +102,12 @@ let
> [...]
>        # Check that every extension has a unqiue .name attribute
>        # and an extid attribute
>        extensions = if nameArray != (lib.unique nameArray) then
>          throw "Firefox addon name needs to be unique"
> -      else if requiresSigning && !lib.hasSuffix "esr" browser.name then
> -        throw "Nix addons are only supported without signature enforcement (eg. Firefox ESR)"
> +      else if browser.requireSigning && !lib.hasSuffix "esr" browser.name then
> +        throw "Nix addons are only supported without signature enforcement (eg. LibreWolf or Firefox Developer Edition)"

```suggestion
      else if browser.requireSigning then
        throw "Nix addons are only supported without signature enforcement (eg. LibreWolf or Firefox Developer Edition)"
```

Signing and sideloading are two different things. And according to https://blog.mozilla.org/addons/2020/03/10/support-for-extension-sideloading-has-ended/ only ESR allows sideloading.

This makes me feel like we need two options.
