From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Thu, 12 Aug 2021 09:43:12 +0000
Message-ID: <131564.rc687556741@nixpkgs.nixlore.dev>
In-Reply-To: <131564.patch.2b5ccab7d8e3@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev> <131564.patch.2b5ccab7d8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564#discussion_r687556741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogre/1.11.x.nix b/pkgs/development/libraries/ogre/1.11.x.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ++ map (x: "-DOGRE_BUILD_PLUGIN_${x}=on")
> +           ([ "BSP" "OCTREE" "PCZ" "PFX" ] ++ lib.optional withNvidiaCg "CG")
> +    ++ map (x: "-DOGRE_BUILD_RENDERSYSTEM_${x}=on") [ "GL" ];
> +
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs =
> +   [ libGLU libGL

```suggestion
  buildInputs = [
    libGLU libGL
```
