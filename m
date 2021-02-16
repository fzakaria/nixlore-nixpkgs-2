From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muso: init at 2.0.0
Date: Tue, 16 Feb 2021 23:41:44 +0000
Message-ID: <113289.rc577216537@nixpkgs.nixlore.dev>
In-Reply-To: <113289.patch.3d4bc22ea505@nixpkgs.nixlore.dev>
References: <113289@nixpkgs.nixlore.dev> <113289.patch.3d4bc22ea505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113289#discussion_r577216537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muso/default.nix b/pkgs/applications/audio/muso/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
> +
> +  preConfigure = ''
> +    substituteInPlace lib/utils.rs \
> +      --replace "/usr/share/muso" \
> +                "$out/share/muso"

```suggestion
      --replace "/usr/share/muso" \
                "$out/share/muso"
```
```suggestion
      --replace "/usr/share/muso" "$out/share/muso"
```
