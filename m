From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapp: init at 1.0
Date: Tue, 16 May 2023 13:14:19 +0000
Message-ID: <231178.rc1195147733@nixpkgs.nixlore.dev>
In-Reply-To: <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
References: <231178@nixpkgs.nixlore.dev> <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231178#discussion_r1195147733
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wapp/default.nix b/pkgs/development/libraries/wapp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  unpackPhase = ''
> +    mkdir -p $out/lib/wapp
> +    cp $src $out/lib/wapp/wapp.tcl
> +    cat <<EOF > $out/lib/wapp/pkgIndex.tcl
> +    package ifneeded wapp 1.0 [list source [file join \$dir wapp.tcl]]
> +    EOF
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/lib/wapp
    cp $src $out/lib/wapp/wapp.tcl
    cat <<EOF > $out/lib/wapp/pkgIndex.tcl
    package ifneeded wapp 1.0 [list source [file join \$dir wapp.tcl]]
    EOF
    
    runHook postInstall
  '';
```
This is not an `unpackPhase`.
Perhaps it should be defined as `installPhase`.
