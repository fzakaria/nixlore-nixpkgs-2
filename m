From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 04 Aug 2022 01:51:26 +0000
Message-ID: <177578.rc937278065@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935027017@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935027017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r937278065
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,103 +1,146 @@
> [...]
> +  shouldInstallManual = true;
> +
> +  outputs = []
> +    ++ lib.optional (self.shouldInstallBin || self.shouldInstallShortcut) "out"
> +    ++ lib.optional self.shouldInstallHeaders "dev"
> +    ++ lib.optional self.shouldInstallManual "man";
> +
> +  # Where to install the godot bin files within the out directory.

I could rename it to godotInstallPath or godotBinInstallPath I guess, so it's clearly specific to these derivations and not some nixpkgs-general thing.  Does that make sense?
