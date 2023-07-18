From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Tue, 18 Jul 2023 19:50:59 +0000
Message-ID: <243533.rc1267244503@nixpkgs.nixlore.dev>
In-Reply-To: <243533.patch.4d0d2601a6e6@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.patch.4d0d2601a6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1267244503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/linux.nix b/pkgs/applications/editors/jetbrains/linux.nix
> @@ -114,11 +118,14 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
>        --set ${hiName}_JDK "$jdk" \
>        --set ${hiName}_VM_OPTIONS ${vmoptsFile}
>  
> +    ln -s "$out/$pname/bin/${loName}.sh" $out/bin/$pname
> +    echo -e '#!/usr/bin/env bash\n'"$out/$pname/bin/remote-dev-server.sh"' "$@"' > $out/$pname/bin/remote-dev-server-wrapped.sh
> +    chmod +x $out/$pname/bin/remote-dev-server-wrapped.sh

Do we actually need this twice or can we remove the symlink?
