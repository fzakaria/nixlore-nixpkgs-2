From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 13:40:43 +0000
Message-ID: <177578.rc899095886@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc899009751@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc899009751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899095886
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -65,39 +83,76 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      homepage = "https://godotengine.org";
> -    description = "Free and Open Source 2D and 3D game engine";
> +    description =
> +      "Free and Open Source 2D and 3D game engine" +
> +      (let bd = self.passthru.buildDescription or null; in if builtins.isNull bd then "" else " (${bd})");

Ah, cool.  Wasn't aware of that one.
