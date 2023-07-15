From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sat, 15 Jul 2023 20:46:38 +0000
Message-ID: <243533.rc1264557862@nixpkgs.nixlore.dev>
In-Reply-To: <243533.rc1264544170@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.rc1264544170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264557862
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

No, I mean instead of wrapping `$out/clion/bin/clion` and putting the result in `$out/bin/clion`, move `$out/clion/bin/clion` to  `$out/clion/bin/.clion_wrapped`, put the wrapper at  `$out/clion/bin/clion` (so the remote ide launch script uses it) and make `$out/bin/clion` a symlink to `$out/clion/bin/clion`
