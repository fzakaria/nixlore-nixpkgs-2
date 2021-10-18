From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm11-ce: add support for aarch64-linux
Date: Mon, 18 Oct 2021 16:57:38 +0000
Message-ID: <141825.rc731132929@nixpkgs.nixlore.dev>
In-Reply-To: <141825.patch.d3ea0893ddb5@nixpkgs.nixlore.dev>
References: <141825@nixpkgs.nixlore.dev> <141825.patch.d3ea0893ddb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141825#discussion_r731132929
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/repository.nix b/pkgs/development/compilers/graalvm/community-edition/repository.nix
> @@ -219,53 +238,60 @@ let
> [...]
> +      }
> +
> +      ${# TODO: Doesn't work on MacOS, we have this error:
> +        # "Launching JShell execution engine threw: Operation not permitted (Bind failed)"
> +        lib.optionalString (javaVersion == "11" && stdenv.isLinux) ''
> +          echo '1 + 1' | $out/bin/jshell
> +        ''
> +      }'';

Mostly formatting changes here (I changed from 4 spaces indentation to 2 to be more consistent with how Nix is generally formatted).
