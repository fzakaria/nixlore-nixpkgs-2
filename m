From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 22:46:01 +0000
Message-ID: <152021.rc775664575@nixpkgs.nixlore.dev>
In-Reply-To: <152021.patch.d5980565d166@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.patch.d5980565d166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r775664575
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gradle unzip makeWrapper icoutils
> +  ] ++ lib.optional stdenv.isDarwin xcbuild;
> +
> +  dontStrip = true;
> +
> +  buildPhase = ''

```suggestion
  buildPhase = lib.optionalString stdenv.isDarwin ''
    export GRADLE_USER_HOME='.gradle'
    export HOME=$(mktemp -d)
    
    # construct a dummy /etc/passwd file - something attempts to determine
    # the user's "real" home using this
    DUMMY_PASSWD=$(realpath ../dummy-passwd)
    cat > $DUMMY_PASSWD <<EOF
    $(whoami)::$(id -u):$(id -g)::$HOME:$SHELL
    EOF
    
    export NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
    export DYLD_INSERT_LIBRARIES=${libredirect}/lib/libredirect.dylib
  '' + ''
```
