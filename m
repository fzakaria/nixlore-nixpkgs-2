From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Godot 4.0 Package
Date: Sun, 27 Jun 2021 16:44:29 +0000
Message-ID: <128279.rc659347375@nixpkgs.nixlore.dev>
In-Reply-To: <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev> <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279#discussion_r659347375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot4/headless.nix b/pkgs/development/tools/godot4/headless.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "godot-headless";
> +  sconsFlags = "target=release_debug platform=server tools=yes";
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    cp bin/godot_server.* $out/bin/godot-headless
> +
> +    mkdir "$dev"
> +    cp -r modules/gdnative/include $dev

```suggestion
    mkdir -p $out/bin $dev
    cp bin/godot_server.* $out/bin/godot-headless
    cp -r modules/gdnative/include $dev
```
