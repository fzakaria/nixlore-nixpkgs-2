From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: update, add tests; hxcpp: build static executables
Date: Sat, 28 Aug 2021 01:02:47 +0000
Message-ID: <135894.rc697781267@nixpkgs.nixlore.dev>
In-Reply-To: <135894.patch.67613f4f9ff4@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev> <135894.patch.67613f4f9ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894#discussion_r697781267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
> @@ -28,12 +28,13 @@ let
> [...]
> +        pname = libname;
> +        inherit version;
>  
>          buildInputs = (attrs.buildInputs or []) ++ [ haxe neko ]; # for setup-hook.sh to work
>          src = fetchzip rec {
>            name = "${libname}-${version}";
> -          url = "http://lib.haxe.org/files/3.0/${withCommas name}.zip";
> +          url = "https://lib.haxe.org/files/3.0/${withCommas name}.zip";

```suggestion
          url = "https://lib.haxe.org/files/${lib.versions.majorMinor version}/${withCommas name}.zip";
```
