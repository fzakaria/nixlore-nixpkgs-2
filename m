From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Sun, 03 Jan 2021 00:11:13 +0000
Message-ID: <108032.rc550935929@nixpkgs.nixlore.dev>
In-Reply-To: <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550935929
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,88 @@ stdenv.mkDerivation {
> [...]
> +      # ensure that the library we provide actually exists
> +      if ! [ -e ${lib.getLib dl.pkg}/lib/${dl.name} ]; then
> +        echo 'The shared library `${lib.getLib dl.pkg}/lib/${dl.name}` does not exist but was given as subtitute for `${dl.name}`'
> +        exit 1
> +      fi
> +      # make the path to the dependency explicit
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> +        echo "patching dlopen(\"${dl.name}\", …) in $file"

```suggestion
        echo "patching dlopen(\"${dl.name}\", …) in $file to ${lib.makeLibraryPath [dl.pkg]}/${dl.name}…"
```
shouldn't hurt to show where we pick the .so from.
