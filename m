From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 18:08:14 +0000
Message-ID: <177578.rc901914112@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901157024@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901157024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901914112
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -65,39 +83,76 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
> +  installManStep = ''
> +    runHook preInstallMan
> +
> +    godotman="$man"/share/man/man6
> +    mkdir -p "$godotman"
> +    cp misc/dist/linux/godot.6 "$godotman"

Ah interesting.  I just kept the logic for this step from what was there before, but rewriting in terms of this `installManPage` script should be an improvement if it works.  I'll look into it.  Thanks!
