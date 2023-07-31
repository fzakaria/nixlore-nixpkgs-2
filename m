From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Mon, 31 Jul 2023 18:42:28 +0000
Message-ID: <238392.rc1279732518@nixpkgs.nixlore.dev>
In-Reply-To: <238392.rc1271474672@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.rc1271474672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1279732518
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/wrapper.nix b/pkgs/games/xash3d/wrapper.nix
> @@ -0,0 +1,44 @@
> [...]
> +    if [ -z "$XASH3D_BASEDIR" ]; then
> +      export XASH3D_BASEDIR=${basedir}
> +    fi
> +
> +    if [ ! -d "$XASH3D_BASEDIR" ]; then
> +      echo "$XASH3D_BASEDIR not found"
> +      exit 1
> +    fi

Um no ? If you try to catch the error in Nix you're catching the error at build time. This is impossible because this here is a runtime error. If the directory `$XASH3D_BASEDIR` doesn't exist at runtime there's an error, but this is fine at build time. Especially that `$XASH3D_BASEDIR` can be changed by the user and so it can be anything at runtime.
