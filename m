From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paper-note: fix build
Date: Thu, 26 Jan 2023 17:00:42 +0000
Message-ID: <212759.rc1088111399@nixpkgs.nixlore.dev>
In-Reply-To: <212759.patch.ae4fd442284c@nixpkgs.nixlore.dev>
References: <212759@nixpkgs.nixlore.dev> <212759.patch.ae4fd442284c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212759#discussion_r1088111399
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
> @@ -44,6 +44,10 @@ stdenv.mkDerivation rec {
>      gtksourceview5
>    ];
>  
> +  patchPhase = ''
> +    sed -i 's/1.2.0/1.2.1/g' src/meson.build

```suggestion
    sed -i 's/1.2.0/${libadwaita.version}/g' src/meson.build
```

Also consider using `substituteInPlace`.
