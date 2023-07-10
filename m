From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Mon, 10 Jul 2023 13:16:31 +0000
Message-ID: <242534.rc1258247985@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1257572740@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1257572740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1258247985
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +       $out/lib/${binaryName}/${binaryName}
> +
> +    makeWrapper $out/lib/${binaryName}/${binaryName} $out/bin/${binaryName} \
> +      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
> +      --prefix PATH : ${lib.makeBinPath [xdg-utils]} \
> +      --prefix LD_LIBRARY_PATH : ${rpath}

This is my first time contribution, I'd guess other packages avoid this as well, do you have any reference package to recommend me ?

I'll start to have a look at others packages to see how it's done, once patchelf is used :  
- `LD_LIBRARY_PATH` will no longer be needed right ?
- Will the `PATH` variable for `xdg-utils` won't be needed ?
