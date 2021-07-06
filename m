From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zrythm: init at 1.0.0-alpha.19.0.1
Date: Tue, 06 Jul 2021 20:32:39 +0000
Message-ID: <129457.rc664859405@nixpkgs.nixlore.dev>
In-Reply-To: <129457.patch.bdde914e990b@nixpkgs.nixlore.dev>
References: <129457@nixpkgs.nixlore.dev> <129457.patch.bdde914e990b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129457#discussion_r664859405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +  '';
> +
> +  postPatch = ''
> +    patchShebangs ext/sh-manpage-completions/run.sh
> +    patchShebangs scripts/generic_guile_wrap.sh
> +    chmod +x scripts/meson-post-install.sh # patchShebangs only works on executable files
> +    patchShebangs scripts/meson-post-install.sh
> +    patchShebangs tools/check_have_unlimited_memlock.sh

```suggestion
    chmod +x scripts/meson-post-install.sh
    patchShebangs ext/sh-manpage-completions/run.sh scripts/generic_guile_wrap.sh \
      scripts/meson-post-install.sh tools/check_have_unlimited_memlock.sh
```
