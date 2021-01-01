From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Fri, 01 Jan 2021 03:01:14 +0000
Message-ID: <108092.rc550723202@nixpkgs.nixlore.dev>
In-Reply-To: <108092.rc550722559@nixpkgs.nixlore.dev>
References: <108092@nixpkgs.nixlore.dev> <108092.rc550722559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108092#discussion_r550723202
X-GitHub-Login: charles-dyfis-net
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

Would you rather we added a dependency on `which`?

I'll grant that semantics aren't identical -- the intent was to be good enough, and (unless you or anyone else feels strongly about it), I'd argue that it is.
