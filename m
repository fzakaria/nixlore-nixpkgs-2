From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] telfhash: unstable-2021-01-29 -> 0.9.8
Date: Sat, 11 Sep 2021 12:35:05 +0000
Message-ID: <137305.rc706607982@nixpkgs.nixlore.dev>
In-Reply-To: <137305.patch.dc56de2d1aab@nixpkgs.nixlore.dev>
References: <137305@nixpkgs.nixlore.dev> <137305.patch.dc56de2d1aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137305#discussion_r706607982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
> @@ -2,32 +2,33 @@
> [...]
>    };
>  
> -  patches = [ ./telfhash-new-tlsh-hash.patch ];
> -
>    # The tlsh library's name is just "tlsh"
>    postPatch = ''
>      substituteInPlace requirements.txt --replace "python-tlsh" "tlsh"
> +    substituteInPlace requirements.txt --replace "py-tlsh" "tlsh"

```suggestion
    substituteInPlace requirements.txt \
    	--replace "python-tlsh" "tlsh" \
       --replace "py-tlsh" "tlsh"
```
