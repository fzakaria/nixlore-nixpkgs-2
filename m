From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sat, 15 Jul 2023 19:51:05 +0000
Message-ID: <243533.rc1264544170@nixpkgs.nixlore.dev>
In-Reply-To: <243533.patch.4d0d2601a6e6@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.patch.4d0d2601a6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264544170
X-GitHub-Login: GenericNerdyUsername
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

Would it be possible to remove this if `$out/bin/clion` (the old place for the wrapper) was a symlink to `$out/clion/bin/clion`(the new place for the wrapper)?
