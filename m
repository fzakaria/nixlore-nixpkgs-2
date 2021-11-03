From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-desktop: init at 1.2.0
Date: Wed, 03 Nov 2021 13:17:09 +0000
Message-ID: <144337.rc741925678@nixpkgs.nixlore.dev>
In-Reply-To: <144337.patch.9fed6feac874@nixpkgs.nixlore.dev>
References: <144337@nixpkgs.nixlore.dev> <144337.patch.9fed6feac874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144337#discussion_r741925678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/firefly-desktop/default.nix b/pkgs/applications/misc/firefly-desktop/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "firefly-desktop";
> +  version = "1.2.0";
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://github.com/iotaledger/firefly/releases/download/desktop-${version}/${pname}-${version}.AppImage";
> +    sha256 = "f3162efcf0407614fd1351af50e95ef180400b747a5cc6b82bc840828a15548d";
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit name src; };

```suggestion
  appimageContents = appimageTools.extractType2 { inherit pname version src; };
```
