From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: 2.0.0 -> 2.1.5
Date: Wed, 26 May 2021 01:11:04 +0000
Message-ID: <124427.rc639333832@nixpkgs.nixlore.dev>
In-Reply-To: <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
References: <124427@nixpkgs.nixlore.dev> <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124427#discussion_r639333832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
> @@ -1,53 +1,65 @@
> [...]
> +  nativeBuildInputs = with pkgs; [ makeWrapper unzip ];
>    installPhase = ''
>      mkdir -p $out/share/runelite
>      mkdir -p $out/share/applications
> +    mkdir -p $out/natives
> +
> +    ${pkgs.unzip}/bin/unzip ${jogl}    'natives/*' -d $out
> +    ${pkgs.unzip}/bin/unzip ${gluegen} 'natives/*' -d $out

```suggestion
    unzip ${jogl}    'natives/*' -d $out
    unzip ${gluegen} 'natives/*' -d $out
```

add to nativeBuildInputs.
