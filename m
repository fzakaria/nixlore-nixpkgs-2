From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 15:08:25 +0000
Message-ID: <177578.rc901777401@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158391@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901777401
X-GitHub-Login: SuperSandro2000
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

You can always perform extra steps with the standard preConfigure and postConfigure.

I don't know why you would want to re-range those steps. They are independent of each other right now and you could execute them in any order.

We don't need to be super flexible for a hypothetical usecase that does not exist yet and overwrites always allow you to totally redefine things if things are totally different. 

Since every Step is only one or two commands they can also easily be copied and have a low chance of breaking.
