From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm2targz: init at 2021.03.16
Date: Mon, 15 Mar 2021 22:34:46 +0000
Message-ID: <116469.rc594729170@nixpkgs.nixlore.dev>
In-Reply-To: <116469.patch.98f353c40509@nixpkgs.nixlore.dev>
References: <116469@nixpkgs.nixlore.dev> <116469.patch.98f353c40509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116469#discussion_r594729170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rpm2targz/default.nix b/pkgs/tools/archivers/rpm2targz/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    install -D -t $out/bin rpmoffset rpm2targz
> +    TMPPWD="$PWD"
> +    cd $out/bin
> +    for i in tar tarbz2 tbz2 tarlzma tgz tarxz txz tarzst; do
> +      ln -s rpm2targz "rpm2$i"
> +    done
> +    cd "$TMPPWD"
> +    unset TMPPWD

```suggestion
    popd
```
