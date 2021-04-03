From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: Add a "bin" and "dev" output
Date: Sat, 03 Apr 2021 13:37:06 +0000
Message-ID: <118406.rc606665823@nixpkgs.nixlore.dev>
In-Reply-To: <118406.patch.6a30a601c7df@nixpkgs.nixlore.dev>
References: <118406@nixpkgs.nixlore.dev> <118406.patch.6a30a601c7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118406#discussion_r606665823
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    # $out for the library and $examples for the example programs (in examples):
>    outputs = [ "out" "examples" ];
>  
> -  nativeBuildInputs = [ meson ninja pkg-config wayland ];
> +  nativeBuildInputs = [ meson ninja pkg-config wayland-scanner ];

I thought this change would be required (which would be very problematic) but luckily it seems like the "bin" output is always added, even if `wayland` isn't in `nativeBuildInputs`. In other words the following still works because `wayland` is in `buildInputs` (but it obviously doesn't work for cross-compilation - both with and without this PR):
```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ];
```

So I guess this shouldn't break anything then.
