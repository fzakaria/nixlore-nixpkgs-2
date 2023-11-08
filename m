From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Wed, 08 Nov 2023 06:50:54 +0000
Message-ID: <244591.rc1386086921@nixpkgs.nixlore.dev>
In-Reply-To: <244591.patch.db262d35698b@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev> <244591.patch.db262d35698b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#discussion_r1386086921
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -102,18 +102,15 @@ let
> [...]
> -
>        # Check that every extension has a unqiue .name attribute
>        # and an extid attribute
>        extensions = if nameArray != (lib.unique nameArray) then
>          throw "Firefox addon name needs to be unique"
> -      else if requiresSigning && !lib.hasSuffix "esr" browser.name then
> -        throw "Nix addons are only supported without signature enforcement (eg. Firefox ESR)"
> +      else if browser.requireSigning && browser.allowAddonSideload then

This should throw when either requireSigning is true or allowAddonSideload is false currently it is only throwing when both are true

```suggestion
      else if browser.requireSigning || !browser.allowAddonSideload then
```
