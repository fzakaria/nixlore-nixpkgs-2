From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minosoft: init at 7ba4569
Date: Wed, 09 Aug 2023 15:48:15 +0000
Message-ID: <244566.rc1288767354@nixpkgs.nixlore.dev>
In-Reply-To: <244566.rc1284782752@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev> <244566.rc1284782752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566#discussion_r1288767354
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  deps = stdenv.mkDerivation {
> +    pname = "${pname}-deps";
> +    inherit version src;
> +    nativeBuildInputs = [ gradle perl ];
> +    buildPhase = ''
> +      export GRADLE_USER_HOME=$(mktemp -d)
> +      # https://github.com/gradle/gradle/issues/4426
> +      ${lib.optionalString stdenv.isDarwin "export TERM=dumb"}

Will evaluate what makes more sense.
