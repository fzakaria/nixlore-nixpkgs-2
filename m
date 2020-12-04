From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Fri, 04 Dec 2020 21:44:51 +0000
Message-ID: <105796.rc536397384@nixpkgs.nixlore.dev>
In-Reply-To: <105796.patch.d3a6a124cf1f@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev> <105796.patch.d3a6a124cf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#discussion_r536397384
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -100,19 +100,21 @@ let
> [...]
> +        policies = lib.optionalAttrs usesNixExtensions  {
>            DisableAppUpdate = true;
>          } //
> -        {
> +        lib.optionalAttrs usesNixExtensions {
>            ExtensionSettings = {
>              "*" = {
>                  blocked_install_message = "You can't have manual extension mixed with nix extensions";

This message should explain how to disable this enforcement.
