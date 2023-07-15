From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sat, 15 Jul 2023 22:20:29 +0000
Message-ID: <243533.rc1264578083@nixpkgs.nixlore.dev>
In-Reply-To: <243533.rc1264544170@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.rc1264544170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264578083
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

Are you saying that instead of having then two executables, the user will end up having just one, in this case Clion, that will be the wrapped script, and because both call the same initial script, if launched without the “run <path to project>” it could just run the IDE like `clion` runs it now, and if provided with those parameters it will run it like `clion-remote-dev-server` does it now?
