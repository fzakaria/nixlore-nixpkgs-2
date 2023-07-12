From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Wed, 12 Jul 2023 18:55:47 +0000
Message-ID: <242534.rc1261605251@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1257572740@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1257572740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1261605251
X-GitHub-Login: SuperSandro2000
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

patchelf replaces LD_LIBRARY_PATH when used correctly but the modification to PATH is still required
