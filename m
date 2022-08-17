From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 17 Aug 2022 11:46:45 +0000
Message-ID: <177578.rc947828878@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r947828878
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/export-templates.nix b/pkgs/development/tools/godot/mono/export-templates.nix
> @@ -0,0 +1,14 @@
> +{ godot-mono }:
> +
> +godot-mono.overrideAttrs (self: base: {
> +  pname = "godot-mono-export-templates";
> +  buildDescription = "mono export templates";
> +  shouldBuildTools = false;
> +  buildTarget = "release";
> +  godotBinInstallPath = "share/godot/templates/${self.version}.stable";

For the mono export templates, this should probably be `"share/godot/templates/${self.version}.stable.mono"`. That would be consistent with the directory name Godot uses for mono templates downloaded by the editor into `~/.local/share/godot/templates/`.
