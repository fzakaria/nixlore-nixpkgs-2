From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Tue, 01 Aug 2023 01:31:40 +0000
Message-ID: <244591.rc1280025945@nixpkgs.nixlore.dev>
In-Reply-To: <244591.rc1279988069@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev> <244591.rc1279988069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#discussion_r1280025945
X-GitHub-Login: Infinidoge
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

Updated the text, added `eg.` in front of your wording for consistency. For my own reference, was this change announced anywhere? I checked a few changelogs for ESR and didn't see any mention of addon signing changes.
