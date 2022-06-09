From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 08:16:18 +0000
Message-ID: <176998.rc893208656@nixpkgs.nixlore.dev>
In-Reply-To: <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev> <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#discussion_r893208656
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -1,57 +1,53 @@
> [...]
> +    language-javascript = final.callPackage generated/language-javascript.nix { };
> +    process = final.callPackage generated/process.nix { };
> +    semialign = final.callPackage generated/semialign.nix { };
> +    bower-json = final.callPackage generated/bower-json.nix { };
> +    witherable = final.callPackage generated/witherable.nix { };
> +    vector = pkgs.haskell.lib.compose.dontCheck (final.callPackage generated/vector.nix { });
> +    lens = pkgs.haskell.lib.compose.dontCheck (final.callPackage generated/lens.nix { });
> +    memory = final.callPackage generated/memory.nix { };

I'm sure you're on the same page, but it would be ideal if this code block could be auto-generated somehow.
