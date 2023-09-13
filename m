From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Wed, 13 Sep 2023 17:44:54 +0000
Message-ID: <242480.rc1324863059@nixpkgs.nixlore.dev>
In-Reply-To: <242480.patch.7c83c3035a48@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev> <242480.patch.7c83c3035a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#discussion_r1324863059
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starruler2/default.nix b/pkgs/games/starruler2/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # Paths of mods to add.
> +  modPaths ? [],
> +}: let
> +  data = callPackage ./data.nix {};
> +  engine = callPackage ./engine.nix {};
> +in
> +  # The game cannot access files outside the working directory,
> +  # so it cannot access files behind symlinks.

As I said in my comment, would be better to say why "The game cannot access files outside the working directory".

What do you think about this comment ?

The symlink issue is baked into Angelscript, the scripting language the game uses for modding. For security, it does not allow accessing files outside particular directories. The game itself is implemented as a mod, so if those files are behind symlinks, the Angelscript engine will refuse to load the game.
```
# The game uses the Angelscript scripting language, which does not allow accessing files outside particular directories.
# Even if those files are behind symlinks, the Angelscript engine will refuse to load those files
```

My misunderstanding came from the fact that I thought that if you place symlinks inside allowed directories, that the game could still allow those symlinks and thus refer to files outside allowed directories, since the symlinks are in allowed directories. That is the misunderstanding to refute.
