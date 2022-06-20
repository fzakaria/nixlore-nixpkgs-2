From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 15:10:46 +0000
Message-ID: <177578.rc901779462@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901779462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  outputs = [ "out" ];
> +  phases = [ "installRunnerPhase" ];
> +
> +  installRunnerPhase = ''
> +    mkdir -p "$out"
> +    cp -R "$runner"/. "$out"
> +  '';

```suggestion
  installPhase = ''
    mkdir -p "$out"
    cp -R "$runner"/. "$out"
  '';
```
Also why are we not using the runner directly? It is already a package.
