From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 12:56:31 +0000
Message-ID: <177578.rc901633109@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901157024@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901157024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901633109
X-GitHub-Login: SuperSandro2000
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

I mean this https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/install-shell-files.sh#L19-L50

Also this phase can be consolidated into the others.
