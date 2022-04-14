From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-ffmpeg: init at 4.4.1-4, use as default for jellyfin
Date: Thu, 14 Apr 2022 22:38:18 +0000
Message-ID: <151617.rc850862909@nixpkgs.nixlore.dev>
In-Reply-To: <151617.patch.e6e91ba24b43@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev> <151617.patch.e6e91ba24b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617#discussion_r850862909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    for file in $(cat debian/patches/series); do
> +      patch -p1 < debian/patches/$file
> +    done
> +
> +    ${old.postPatch}

```suggestion
    ${old.postPatch or ""}
```
