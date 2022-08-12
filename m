From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeeyes: fix double wrap
Date: Fri, 12 Aug 2022 13:45:57 +0000
Message-ID: <182329.rc944481440@nixpkgs.nixlore.dev>
In-Reply-To: <182329.patch.f411f4ae7a03@nixpkgs.nixlore.dev>
References: <182329@nixpkgs.nixlore.dev> <182329.patch.f411f4ae7a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182329#discussion_r944481440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/safeeyes/default.nix b/pkgs/applications/misc/safeeyes/default.nix
> @@ -16,59 +29,55 @@ in buildPythonApplication rec {
> [...]
> +    alsa-utils
> +    wlrctl
> +    xprintidle
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    ln -s safeeyes/platform/icons $out/share/icons

```suggestion
    cp safeeyes/platform/icons $out/share/icons/
```
