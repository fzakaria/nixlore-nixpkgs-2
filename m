From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: support unsigned extensions in wrapper
Date: Fri, 09 Jun 2023 22:06:29 +0000
Message-ID: <236933.rc1224826514@nixpkgs.nixlore.dev>
In-Reply-To: <236933.patch.f2c004acb490@nixpkgs.nixlore.dev>
References: <236933@nixpkgs.nixlore.dev> <236933.patch.f2c004acb490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236933#discussion_r1224826514
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -102,15 +102,10 @@ let
> [...]
> -                     -> toString browser.MOZ_REQUIRE_SIGNING != "";
> -
>        # Check that every extension has a unqiue .name attribute
>        # and an extid attribute
>        extensions = if nameArray != (lib.unique nameArray) then
>          throw "Firefox addon name needs to be unique"
> -      else if requiresSigning && !lib.hasSuffix "esr" browser.name then
> -        throw "Nix addons are only supported without signature enforcement (eg. Firefox ESR)"

Perhaps we still want *something* here, perhaps for folks who wrap a “-bin” package? Not sure if folks do that or it works.
