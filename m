From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubootOdroidN2: init
Date: Wed, 26 Jul 2023 00:29:25 +0000
Message-ID: <245100.rc1274242104@nixpkgs.nixlore.dev>
In-Reply-To: <245100@nixpkgs.nixlore.dev>
References: <245100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245100#discussion_r1274242104
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/meson64-tools/default.nix b/pkgs/misc/meson64-tools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  # Also prefix tool names since some names are really generic (e.g. `pkg`).
> +  # Otherwise something could shadow those generic names in other builds.
> +  postInstall = ''
> +    (cd $out/bin
> +      for bin in *; do
> +        ln -s $bin meson64-$bin

```suggestion
        ln -s $bin meson64-g12-$bin
```

Since then, I've learned more about Amlogic (meson). There are families of hardware (different SoCs configured broadly the same) and those families can be grouped in "supersets" for how they work

 - https://linux-meson.com/hardware.html#supported-wip-soc-families

As far as I know, up to today, there are only "super-families", `gx` and `g12`. (I suspect gx is g10, follow-up from meson8, which was a follow-up from meson6?)

This would better represent what the tool does, since it's a replacement for `aml_encrypt_g12b`, which is used basically for all g12 family devices.
