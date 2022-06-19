From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:29:40 +0000
Message-ID: <177578.rc901171610@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158391@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901171610
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/default.nix b/pkgs/development/tools/godot/mono/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    <configuration>
> +      <packageSources>
> +        <add key="${self.pname}-deps" value="${self.nugetSource}/lib" />
> +      </packageSources>
> +    </configuration>
> +  '';
> +
> +  configureSteps = [ "configureHomeStep" "configureNugetStep" "stageGlueStep" ];

It seems more flexible to just let the overriding derivation specify the steps they want to run.  They may want to add steps or rearrange steps, not just filter out one of them.  Simply having one big configure phase with a flag that disables sections of it presumes a lot about what an overrider might want to do.
