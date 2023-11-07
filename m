From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Tue, 07 Nov 2023 22:47:37 +0000
Message-ID: <244591.rc1385688625@nixpkgs.nixlore.dev>
In-Reply-To: <244591.rc1385096739@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev> <244591.rc1385096739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#discussion_r1385688625
X-GitHub-Login: Infinidoge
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

Hmm. The unfortunate consequence of another option is that (to my knowledge) nothing in Nixpkgs would work with that part of the wrapper by default, thus requiring compiling Firefox yourself.

Would it be reasonable/possible to add those variants to be built by hydra and cached?
