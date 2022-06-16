From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 12:00:30 +0000
Message-ID: <177578.rc899006656@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1008927507@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1008927507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899006656
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/headless.nix b/pkgs/development/tools/godot/headless.nix
> @@ -1,18 +1,21 @@
> [...]
>  
> -    mkdir -p "$man/share/man/man6"
> -    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
> -  '';
> -  meta.description =
> -    "Free and Open Source 2D and 3D game engine (headless build)";
> -  meta.maintainers = with lib.maintainers; [ twey yusdacra ];
> +  meta = let bm = base.meta; in bm // {

```suggestion
  meta = base.meta // {
```
