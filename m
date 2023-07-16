From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sun, 16 Jul 2023 00:35:47 +0000
Message-ID: <243533.rc1264588169@nixpkgs.nixlore.dev>
In-Reply-To: <243533.rc1264544170@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.rc1264544170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264588169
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

I fully understand now. I didn't realise you were talking about the previous wrapper in the installPhase.

I have added a new commit removing the second wrapper, and I've tested it and it all still works great.

The reason why I created a wrapping script for the remote dev server as well is because the original script contains `$0` references that broke when I tried with a simple symlink, but now there is no more duplication about the makeWrapper variables!
