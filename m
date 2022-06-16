From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 12:00:19 +0000
Message-ID: <177578.rc899006489@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1008927507@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1008927507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899006489
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/default.nix b/pkgs/development/tools/godot/mono/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  '';
> +
> +  postInstallShortcut = ''
> +    mv "$share"/applications/org.godotengine.Godot.desktop "$share"/applications/org.godotengine.GodotMono.desktop
> +    substituteInPlace "$share"/applications/org.godotengine.GodotMono.desktop --replace "Name=Godot Engine" "Name=Godot Engine (Mono)"
> +  '';
> +
> +  meta = let bm = base.meta; in bm // {

```suggestion
  meta = base.meta // {
```
