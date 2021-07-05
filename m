From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Mon, 05 Jul 2021 17:51:06 +0000
Message-ID: <128970.rc664071585@nixpkgs.nixlore.dev>
In-Reply-To: <128970.patch.09eacdb0dfb4@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.patch.09eacdb0dfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r664071585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan.nix b/pkgs/desktops/arcan/arcan.nix
> @@ -0,0 +1,156 @@
> [...]
> +    rev = "8fc192bbc74d44587a8ae8edf08f19dd671f2cee";
> +    hash = "sha256-nw6xB9gOr5HT211YVYnqqrBhI+nji/0FBPQil7W8914=";
> +  };
> +
> +  postUnpack = lib.optional (openal == null) ''
> +    (cd $sourceRoot/external/git/
> +     cp -a ${letoram-openal-src}/ openal/
> +     chmod --recursive 744 openal/)

```suggestion
    (
      cd $sourceRoot/external/git/
      cp -a ${letoram-openal-src}/ openal/
      chmod --recursive 744 openal/
    )
```
744 is what in ugo+rwx?
