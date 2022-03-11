From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammactl: init at unstable-2021-09-13
Date: Fri, 11 Mar 2022 23:51:54 +0000
Message-ID: <163388.rc825197826@nixpkgs.nixlore.dev>
In-Reply-To: <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
References: <163388@nixpkgs.nixlore.dev> <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163388#discussion_r825197826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-gammactl/default.nix b/pkgs/tools/wayland/wl-gammactl/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [ wayland wlroots gtk3 ];
> +
> +  postUnpack = ''
> +    rmdir source/wlr-protocols
> +    ln -s ${wlr-protocols}/share/wlr-protocols source
> +  '';
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
