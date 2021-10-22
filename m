From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 1.1.39 -> 1.1.42
Date: Fri, 22 Oct 2021 15:42:19 +0000
Message-ID: <140273.rc734654034@nixpkgs.nixlore.dev>
In-Reply-To: <140273.patch.c28e9c4c50d5@nixpkgs.nixlore.dev>
References: <140273@nixpkgs.nixlore.dev> <140273.patch.c28e9c4c50d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140273#discussion_r734654034
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/update.py b/pkgs/games/factorio/update.py
> @@ -89,7 +89,9 @@ def generate_our_versions(factorio_versions: FactorioVersionsJSON) -> OurVersion
>      for system in SYSTEMS:
>          for release_type in RELEASE_TYPES:
>              for release_channel in RELEASE_CHANNELS:
> -                version = factorio_versions[release_channel.name][release_type.name]
> +                version = factorio_versions[release_channel.name].get(release_type.name)
> +                if version == None:
> +                    continue

Good catch.  This causes `version.json` not to include (in current circumstances) info for the `demo` artefact in the `experimental` channel... which doesn't seem to be made available in nixpkgs anyhow.
