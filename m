From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Sun, 02 Jul 2023 22:01:55 +0000
Message-ID: <215829.rc1249825540@nixpkgs.nixlore.dev>
In-Reply-To: <215829.rc1241264022@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.rc1241264022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1249825540
X-GitHub-Login: ajs124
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

it (probably) isn't, but you can just define it. instead of setting `rev = version`, just use the actual commit hash, instead of the tag.
