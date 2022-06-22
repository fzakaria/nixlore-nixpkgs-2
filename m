From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 22 Jun 2022 18:47:21 +0000
Message-ID: <177578.rc904120990@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158391@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r904120990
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

Actually, I came around to your way of thinking with regards to these "steps".  I'm removing them and using a flag to toggle off certain steps.
