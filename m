From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammactl: init at unstable-2021-09-13
Date: Fri, 11 Mar 2022 22:48:17 +0000
Message-ID: <163388.rc825175230@nixpkgs.nixlore.dev>
In-Reply-To: <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
References: <163388@nixpkgs.nixlore.dev> <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163388#discussion_r825175230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-gammactl/default.nix b/pkgs/tools/wayland/wl-gammactl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "e2385950d97a3baf1b6e2f064dd419ccec179586";
> +    sha256 = "8iMJK4O/sNIGPOBZQEfK47K6OjT6sxYFe19O2r/VSr8=";
> +  };
> +
> +  nativeBuildInputs = [ meson pkg-config ninja git ];
> +  buildInputs = [ wayland wlroots gtk3 ];
> +
> +  postUnpack = "cp -r ${wlr-protocols}/share/wlr-protocols source";

```suggestion
  postUnpack = ''
    cp -r ${wlr-protocols}/share/wlr-protocols source
  '';
```
could we use `ln -s`?
