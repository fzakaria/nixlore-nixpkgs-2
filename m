From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhythmbox: fix python plugin PYTHONPATH
Date: Sun, 27 Mar 2022 13:55:29 +0000
Message-ID: <162976.rc835911478@nixpkgs.nixlore.dev>
In-Reply-To: <162976.patch.e5132de7db87@nixpkgs.nixlore.dev>
References: <162976@nixpkgs.nixlore.dev> <162976.patch.e5132de7db87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162976#discussion_r835911478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
> @@ -83,6 +87,13 @@ in stdenv.mkDerivation rec {
>      "--with-libsecret"
>    ];
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PYTHONPATH : "${python3.pkgs.pygobject3}/${python3.sitePackages}"
> +      --prefix PYTHONPATH : "$out/lib/rhythmbox/plugins/"

```suggestion
      --prefix PYTHONPATH : "${python3.pkgs.pygobject3}/${python3.sitePackages}:$out/lib/rhythmbox/plugins/"
```
