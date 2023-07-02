From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Sun, 02 Jul 2023 21:56:13 +0000
Message-ID: <215829.rc1249818933@nixpkgs.nixlore.dev>
In-Reply-To: <215829.rc1241264022@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.rc1241264022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1249818933
X-GitHub-Login: Garmelon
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

> You mean the github release tar? As far as I understood it you need the commit hash and the version number which are both attributes already defined in the `.nix` file, can you not re-use those? Sorry if I'm not getting something.

Where is the commit hash defined in the .nix file? Getting the commit hash is the reason I'm trying to access the tar in the first place. Once I have the hash, getting godot to use it is the easy part.
