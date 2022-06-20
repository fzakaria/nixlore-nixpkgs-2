From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 14:15:24 +0000
Message-ID: <177578.rc901711582@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158241@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901711582
X-GitHub-Login: SuperSandro2000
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

Everything that mkDerivation does not understand and is not used as a nix variable is passed as a bash variable into the builder. Because of that variables like this should be in a let in.
