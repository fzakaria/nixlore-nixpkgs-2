From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 12:04:50 +0000
Message-ID: <177578.rc899009751@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1008927507@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1008927507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899009751
X-GitHub-Login: 90-008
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

```suggestion
      "Free and Open Source 2D and 3D game engine" +
      (let bd = self.passthru.buildDescription or null; in lib.optionalString (bd != null) " (${bd})");
```
looks more clear.
