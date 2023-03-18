From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 16:15:49 +0000
Message-ID: <221862.rc1141045175@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141045175
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    # Create a wrapper script for the executable
> +    mkdir -p $out/bin
> +    cat > $out/bin/${name} <<EOF
> +    #!${stdenv.shell}
> +    nohup $opt/pulsar --no-sandbox "\$@" > /dev/null 2>&1 &
> +    EOF
> +    chmod +x $out/bin/${name}

```suggestion
    chmod +x $out/bin/${pname}
```

This wrapper could maybe be written with `writeScript` and linked into place instead, but I have no strong opinion on that considering how simple this wrapper is.
