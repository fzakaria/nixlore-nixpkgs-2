From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: support unsigned extensions in wrapper
Date: Fri, 09 Jun 2023 22:07:02 +0000
Message-ID: <236933.rc1224826903@nixpkgs.nixlore.dev>
In-Reply-To: <236933.patch.f2c004acb490@nixpkgs.nixlore.dev>
References: <236933@nixpkgs.nixlore.dev> <236933.patch.f2c004acb490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236933#discussion_r1224826903
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -133,15 +128,13 @@ let
>              ret // {
>                "${e.extid}" = {
>                  installation_mode = "allowed";
> +                # We use a placeholder for a non-existent output so it does
> +                # *not* get replaced in this build, and we can manually replace
> +                # it later with the wrapper’s output path.
> +                install_url = "file://${placeholder "ext_install_url"}/${e.extid}.xpi";

This is perhaps a bit odd, I’m open to alternatives.
