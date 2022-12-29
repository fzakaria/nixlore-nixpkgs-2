From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 29 Dec 2022 18:05:16 +0000
Message-ID: <177578.rc1059087425@nixpkgs.nixlore.dev>
In-Reply-To: <177578.patch.e555a7b3d19e@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.patch.e555a7b3d19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1059087425
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/mono/default.nix b/pkgs/development/tools/godot/3/mono/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  sconsFlags = base.sconsFlags ++ [
> +    "module_mono_enabled=true"
> +    "mono_prefix=${mono}"
> +  ];
> +
> +  shouldConfigureNuget = true;

Probably out of the loop but why do we need `shouldConfigureNuget` at all in make-deps? It's the only usage of it being overridden to false that I can see.
