From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 11:57:09 +0000
Message-ID: <177578.rc899004094@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1008927507@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1008927507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899004094
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/default.nix b/pkgs/development/tools/godot/mono/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +    buildDescription = "mono build";
> +  };
> +
> +  nativeBuildInputs = base.nativeBuildInputs ++ [
> +    mono
> +    dotnet-sdk
> +    nuget-to-nix # Not needed to build, but used manually inside a development shell after buildPhase to generate deps.nix.

I'm not sure, but I think it would be better to write a separate script that generates the `deps.nix` instead of stuffing it in the derivation. You can still use the phases of this derivation as they are exposed, and add `nuget-to-nix` to a script to generate it automatically instead of using a devshell and do it manually.
