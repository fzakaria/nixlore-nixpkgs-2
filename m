From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 02 Aug 2022 01:15:14 +0000
Message-ID: <177578.rc935030334@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1058002697@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1058002697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r935030334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,75 @@
> +{ godot-mono
> +, lib
> +, nuget-to-nix
> +, path
> +, stdenv
> +}:
> +
> +# This script generates deps.nix in your current directory. To use it, simply do:

This extra indirection just needlessly complicates things. We can just write a bash script that uses a nix-shell as the shebang. This would also make debugging a walk in the park.
