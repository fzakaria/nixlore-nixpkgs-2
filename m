From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Zoned Storage libraries + helper executables
Date: Sun, 04 Sep 2022 12:56:03 +0000
Message-ID: <189672.rc962309626@nixpkgs.nixlore.dev>
In-Reply-To: <189672.patch.8a773bd46aa6@nixpkgs.nixlore.dev>
References: <189672@nixpkgs.nixlore.dev> <189672.patch.8a773bd46aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189672#discussion_r962309626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libzbd/default.nix b/pkgs/os-specific/linux/libzbd/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoconf-archive # this can be removed with the next release
> +    autoreconfHook
> +    libtool
> +  ];
> +
> +  buildInputs = lib.optionals guiSupport [gtk3 pkg-config];

```suggestion
  buildInputs = lib.optionals guiSupport [ gtk3 ];
```
pkg-config goes to nativeBuildInputs.
