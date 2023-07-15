From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sat, 15 Jul 2023 21:31:13 +0000
Message-ID: <243533.rc1264563176@nixpkgs.nixlore.dev>
In-Reply-To: <243533.rc1264544170@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.rc1264544170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264563176
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/linux.nix b/pkgs/applications/editors/jetbrains/linux.nix
> @@ -119,6 +123,18 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
> [...]
> +          --prefix PATH : "$out/libexec/$pname:${lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
> +          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath ([ stdenv.cc.cc.lib libsecret e2fsprogs libnotify ])}" \
> +          --set-default JDK_HOME "${jdk}" \
> +          --set-default JAVA_HOME "${jdk}"
> +      fi
> +    fi
> +  '';
> +

Well the thing I would be wrapping is not `clion` in this case, it would be `$out/clion/bin/remote-dev-server.sh`.
There are 2 executables that get installed `clion` and `clion-remote-dev-server`. 

`Clion` is the normal IDE in this case and is a binary, and `clion-remote-dev-server` is a script that sets up a bunch of variables and at the end calls `remote-dev-server.sh` which is what this is, wrapped.

If I just symlink clion to it, I lose the normal IDE, and I only get the remote extension functionality.

I might misunderstand your comment.
