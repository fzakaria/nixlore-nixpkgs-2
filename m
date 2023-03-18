From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 16:15:41 +0000
Message-ID: <221862.rc1141045145@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141045145
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    ln -s ${pkgs.git}/bin/git $dugite/git/libexec/git-core/git
> +
> +    # Patch the bundled node executables
> +    find $opt -name "*.node" -exec patchelf --set-rpath "${newLibpath}:$opt" {} \;
> +
> +    # Create a wrapper script for the executable
> +    mkdir -p $out/bin
> +    cat > $out/bin/${name} <<EOF

```suggestion
    cat > $out/bin/${pname} <<EOF
```
