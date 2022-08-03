From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 03 Aug 2022 23:52:43 +0000
Message-ID: <177578.rc937225703@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935027017@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935027017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r937225703
X-GitHub-Login: SuperSandro2000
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

I think we should rename this. Right now you can easily confuse it with a variable from stdenv. I don't have a good suggestion right now.
