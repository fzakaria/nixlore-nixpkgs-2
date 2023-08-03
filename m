From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mya: init at 1.0.0
Date: Thu, 03 Aug 2023 20:54:02 +0000
Message-ID: <240405.rc1283709901@nixpkgs.nixlore.dev>
In-Reply-To: <240405.rc1283704790@nixpkgs.nixlore.dev>
References: <240405@nixpkgs.nixlore.dev> <240405.rc1283704790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240405#discussion_r1283709901
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/myanimelist-cli/default.nix b/pkgs/applications/misc/myanimelist-cli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://github.com/jmakhack/myanimelist-cli";
> +    changelog = "https://github.com/jmakhack/myanimelist-cli/releases/tag/v${finalAttrs.version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pbsds ];
> +    mainProgram = "mya";
> +    platforms = platforms.all;
> +    # FIXME: darwin maintainer needed
> +    broken = stdenv.isDarwin; # src/mya.c:4:10: fatal error: 'argp.h' file not found

Maybe `lib.optionals (!stdenv.hostPlatform.isGnu)` is the right logic.
