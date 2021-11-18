From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 4.3.0
Date: Thu, 18 Nov 2021 11:03:48 +0000
Message-ID: <142812.rc752132968@nixpkgs.nixlore.dev>
In-Reply-To: <142812.patch.4f8553a9a805@nixpkgs.nixlore.dev>
References: <142812@nixpkgs.nixlore.dev> <142812.patch.4f8553a9a805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142812#discussion_r752132968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doCheck = false;
> +
> +  # this file has to be copied here instead of generated at build time because
> +  # rivalcfg --update-udev will fail if it detects a supported device but cannot
> +  # access it
> +  # it should probably be regenerated on version bumps
> +  postInstall = ''
> +    set -x

```suggestion
```
this can be achieve by suppling -v to nix-build.
