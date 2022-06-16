From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 11:59:10 +0000
Message-ID: <177578.rc899005606@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1008927507@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1008927507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899005606
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/glue.nix b/pkgs/development/tools/godot/mono/glue.nix
> @@ -0,0 +1,36 @@
> [...]
> +    glue="$out"/modules/mono/glue
> +    mkdir -p "$glue"
> +    bin/godot_server.x11.tools.64.mono --generate-mono-glue "$glue"
> +
> +    runHook postInstallGlue
> +  '';
> +
> +  meta = let bm = base.meta; in bm // {

```suggestion
  meta = base.meta // {
```
