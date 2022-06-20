From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 19:55:52 +0000
Message-ID: <177578.rc901967690@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158391@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901967690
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

I _can_ utilize the `postConfigureHooks` rather than overriding `configurePhase`, and now that I think about it that would be better since overriding `configurePhase` replaces whatever the godot derivation might do in the future.  However, I don't want to just do this:

```nix
{
  postConfigureHooks = [
    (''
       # contents of configureHomeStep
     '')
    (''
       # contents of configureNugetStep
     '')
    (''
       # ccontents of stageGlueStep
     '')
  ];
}
```
Because the overriding derivation (e.g. make-deps.nix) can't easily say "do all the steps except for the one that configures nuget".

How about this?
```nix
{
  # ...
  passthru = {
    # ...
    configureSteps = [ "configureHomeStep" "configureNugetStep" "stageGlueStep" ];
    # ...
  };

  postConfigureHooks = builtins.map (s: "eval \"\$${s}\"") self.passthru.configureSteps;

  configureHomeStep = ...;
  configureNugetStep = ...;
  stageGlueStep = ...;
  # ...
}
```
Moved configureSteps into passthru since it's no longer needed directly within the configurePhase, and then removed the override of configurePhase and replaced it with a list of postConfigureHooks (which just evals each of the steps)
