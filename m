From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 18:39:06 +0000
Message-ID: <177578.rc901931910@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158241@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901931910
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/default.nix b/pkgs/development/tools/godot/mono/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  nugetConfig = writeText "NuGet.Config" ''
> +    <?xml version="1.0" encoding="utf-8"?>
> +    <configuration>
> +      <packageSources>
> +        <add key="${self.pname}-deps" value="${self.nugetSource}/lib" />
> +      </packageSources>
> +    </configuration>
> +  '';

Oh i see, you mean `nugetConfig` itself should be passed into `configureNugetStep` as `${nugetConfig}`, rather than exposing it as a bash variable and using it as `$nugetConfig`.  Why?  If there's a good reason for this, I can move it into passthru, and rewrite `configureNugetStep` to do:
```sh
ln -s "${self.passthru.nugetConfig}" ~/.nuget/NuGet/NuGet.Config
```
But I'm not sure what this buys us.
