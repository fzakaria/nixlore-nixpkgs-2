From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 12:54:24 +0000
Message-ID: <248091.rc1288437966@nixpkgs.nixlore.dev>
In-Reply-To: <248091.patch.7c45a46aa967@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev> <248091.patch.7c45a46aa967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091#discussion_r1288437966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/darwin.nix b/pkgs/applications/audio/plexamp/darwin.nix
> @@ -0,0 +1,42 @@
> [...]
> +    else
> +      (
> +        fetchurl
> +          {
> +            url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.dmg";
> +            sha256 = "sha256-gXJySo/8LwDkyR0mJNou5BD+7oxx6Crmcatf/uyMTjQ=";
> +          }
> +      );

```suggestion
  src = if stdenv.isAarch64 then 
    fetchurl {
        url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-arm64.dmg";
        sha256 = "sha256-VmADu5vC2SZs930mgSw0uF69xSsPfTy/1feBYTHM55g=";
      }
    else
      fetchurl {
        url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.dmg";
        sha256 = "sha256-gXJySo/8LwDkyR0mJNou5BD+7oxx6Crmcatf/uyMTjQ=";
      };
```
