From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airbuddy: 2.6.3 -> 2.7
Date: Tue, 11 Jul 2023 09:42:43 +0000
Message-ID: <242305.rc1259487792@nixpkgs.nixlore.dev>
In-Reply-To: <242305.patch.1a6a06a4ceab@nixpkgs.nixlore.dev>
References: <242305@nixpkgs.nixlore.dev> <242305.patch.1a6a06a4ceab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242305#discussion_r1259487792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/airbuddy/default.nix b/pkgs/os-specific/darwin/airbuddy/default.nix
> @@ -21,6 +21,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ undmg ];
>  
> +  # AirBuddy.dmg is not HFS formatted, default unpackPhase fails
> +  # https://discourse.nixos.org/t/help-with-error-only-hfs-file-systems-are-supported-on-ventura
> +  unpackCmd = ''
> +    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi

```suggestion
```
How should this fail?
