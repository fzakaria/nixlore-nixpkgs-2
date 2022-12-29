From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 29 Dec 2022 17:37:12 +0000
Message-ID: <177578.rc1059075987@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1232666329@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1232666329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1059075987
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/export-template.nix b/pkgs/development/tools/godot/3/export-template.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +godot.overrideAttrs (self: base: {
> +  pname = "godot-export-template";
> +  buildDescription = "nix export template";
> +  shouldBuildTools = false;
> +  buildTarget = "release";
> +  godotBinInstallPath = "share/godot/templates/${self.version}.stable";
> +  installedGodotBinName = "nix_${self.buildPlatform}_64_${self.buildTarget}";

Small question, are there generic export templates that work across Nix? E.g. the way I understand it is that we install our own nix templates, but I wonder whether it has been patchelf'd and as such would work as a generic template.
I don't think having a nix specific export template would be very useful on its own because of how Nix works, so interested to hear about the reasoning here.
