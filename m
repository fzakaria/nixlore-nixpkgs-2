From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 13:38:13 +0000
Message-ID: <177578.rc899093417@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc899005305@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc899005305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899093417
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/export-templates.nix b/pkgs/development/tools/godot/mono/export-templates.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  binInstallPath = "share/godot/templates/${self.version}.stable";
> +  installedGodotBinName = "linux_${self.passthru.sconsFlagSet.platform}_64_${self.passthru.sconsFlagSet.target}";
> +
> +  outputs = [ "out" ];
> +  installSteps = [ "installBinStep" ];
> +
> +  meta = let bm = base.meta; in bm // {

I initially added that because at one point in my refactor I actually used `bm`, and then just left it in.  I'll go back and remove these.
