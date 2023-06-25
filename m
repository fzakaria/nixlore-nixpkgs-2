From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Sun, 25 Jun 2023 18:54:55 +0000
Message-ID: <215829.rc1241264022@nixpkgs.nixlore.dev>
In-Reply-To: <215829.patch.f37c9c60d2c8@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.patch.f37c9c60d2c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1241264022
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
> @@ -59,7 +49,17 @@ stdenv.mkDerivation rec {
> [...]
> +    #
> +    # `methods.py` reads the commit hash from `.git/HEAD` and manually follows
> +    # refs. It would suffice to write the actual version hash to `.git/HEAD`,
> +    # maybe using `git get-tar-commit-id` on the downloaded tar file.
> +    #
> +    # See also 'hash' in
> +    # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
> +    leaveDotGit = true;

If possible you should try to avoid `leaveDotGit = true;` as much as possible since it isn't really reproducible and instead use search and replace to write the version number at the correct position or write a file with the needed content at .git/HEAD as you mentioned in the comment above.
