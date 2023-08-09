From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 12:51:56 +0000
Message-ID: <248091.rc1288434940@nixpkgs.nixlore.dev>
In-Reply-To: <248091.patch.378ade7f8559@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev> <248091.patch.378ade7f8559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091#discussion_r1288434940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/linux.nix b/pkgs/applications/audio/plexamp/linux.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
> +    name = "${pname}-${version}.AppImage";
> +    sha512 = "7NQmH42yzItReQ5WPdcbNPr/xed74H4UyDNlX5PGmoJRBpV1RdeuW1KRweIWfYNhw0KeqULVTjr/aCggoWp4WA==";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name pname version src;

```suggestion
    inherit pname version src;
```
providing name and pname+version is unecessary
