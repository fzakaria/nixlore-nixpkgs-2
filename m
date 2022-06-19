From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 21:18:12 +0000
Message-ID: <177578.rc901158550@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1011566964@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1011566964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901158550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    if [ "$1" ]; then
> +      mkdir -p "$1"
> +
> +      if [ "$(ls -A "$1")" ]; then
> +        echo "Directory \"$1\" is not empty!" 1>&2
> +        exit 1
> +      fi

This stops the script from running after a failed run, right? Such behavior is not desirable.
