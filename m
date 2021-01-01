From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Fri, 01 Jan 2021 02:54:40 +0000
Message-ID: <108092.rc550722559@nixpkgs.nixlore.dev>
In-Reply-To: <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
References: <108092@nixpkgs.nixlore.dev> <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108092#discussion_r550722559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share
> +    cp -a ./BIN/. $out/share/${pname}
> +
> +    cat > $out/bin/${pname} <<EOF
> +    #!${runtimeShell}
> +    export JAVA_HOME=${jdk11} PATH=${jdk11}/bin:$PATH FREEPLANE_BASE_DIR=$out/share/${pname}
> +    which() { command -v "$@"; }

which and command -v are not the same because command -v also detects functions like cat() even if there is no cat binary.
