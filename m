From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Wed, 21 Apr 2021 01:02:12 +0000
Message-ID: <119986.rc617131149@nixpkgs.nixlore.dev>
In-Reply-To: <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r617131149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -146,28 +148,27 @@ let
> [...]
>      inherit wxGTK python wxPython;
> -    inherit debug withI18n withOCC withOCE withNgspice withScripting;
> +    inherit debug sanitize withI18n withOCC withOCE withNgspice withScripting withWayland;
>    };
>  
>    inherit pname;
> -  version = kicadVersion;
> +  version = if (stable) then kicadVersion else builtins.substring 0 10 src.src.rev;

```suggestion
  version = if stable then kicadVersion else builtins.substring 0 10 src.src.rev;
```
