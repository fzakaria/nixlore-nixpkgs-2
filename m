From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: 1.5.4 -> 1.5.9
Date: Mon, 08 Nov 2021 09:41:01 +0000
Message-ID: <145039.rc744551327@nixpkgs.nixlore.dev>
In-Reply-To: <145039@nixpkgs.nixlore.dev>
References: <145039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145039#discussion_r744551327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/epoxy/default.nix b/pkgs/development/libraries/epoxy/default.nix
> @@ -1,41 +1,60 @@
> [...]
> +  nativeBuildInputs = [ meson ninja pkg-config utilmacros python3 ];
> +
> +  buildInputs = [ libGL libX11 ];
> +
> +  mesonFlags = [
> +    "-Dtests=${if doCheck then "true" else "false"}"
> +  ]
> +  ++ optional stdenv.isDarwin "-Dglx=yes";

```suggestion
  ] ++ optional stdenv.isDarwin "-Dglx=yes";
```
