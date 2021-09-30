From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: fix desktop item
Date: Thu, 30 Sep 2021 12:15:50 +0000
Message-ID: <137096.rc719345108@nixpkgs.nixlore.dev>
In-Reply-To: <137096.patch.a008d288c388@nixpkgs.nixlore.dev>
References: <137096@nixpkgs.nixlore.dev> <137096.patch.a008d288c388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137096#discussion_r719345108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -36,6 +36,18 @@ in py.buildPythonApplication rec {
>      makeWrapperArgs+=("''${qtWrapperArgs[@]}")
>    '';
>  
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/friture.desktop --replace usr/bin/friture friture
> +
> +    for size in 16 32 128 256 512
> +    do

```suggestion
    for size in 16 32 128 256 512; do
```
