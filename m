From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Wed, 26 Apr 2023 21:52:54 +0000
Message-ID: <179752.rc1178433492@nixpkgs.nixlore.dev>
In-Reply-To: <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1178433492
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  qtWrapperArgs = [
> +    "--prefix PATH : ${placeholder "out"}/bin"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/share/cantor/sagebackend/cantor-execsage \
> +      --prefix PATH : ${sage.with-env}/bin

I am not sure if I should use wrapProgram or if I should just edit the file to have an absolute path to sage-ipython. The file's contents are

```
#!/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash

export SAGE_ROOT="$($1 --root)"

# Sage 9.2 stop source sage-env-config automatically, so do it manually
if [[ -f $SAGE_ROOT"/bin/sage-env" ]]; then
    if [[ -f $SAGE_ROOT"/bin/sage-env-config" ]]; then
        source "$SAGE_ROOT/bin/sage-env-config" >&2
    fi
    . "$SAGE_ROOT/bin/sage-env" >&2
elif [[ -f $SAGE_ROOT"/local/bin/sage-env" ]]; then
    if [[ -f $SAGE_ROOT"/local/bin/sage-env-config" ]]; then
        source "$SAGE_ROOT/local/bin/sage-env-config" >&2
    fi
    . "$SAGE_ROOT/local/bin/sage-env" >&2
elif [[ -f $SAGE_ROOT"/src/bin/sage-env" ]]; then
    if [[ -f $SAGE_ROOT"/src/bin/sage-env-config" ]]; then
        source "$SAGE_ROOT/src/bin/sage-env-config" >&2
    fi
    . "$SAGE_ROOT/src/bin/sage-env" >&2
fi

exec sage-ipython -i --simple-prompt
```
