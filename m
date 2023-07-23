From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.1.0
Date: Sun, 23 Jul 2023 15:59:28 +0000
Message-ID: <164043.rc1271473520@nixpkgs.nixlore.dev>
In-Reply-To: <164043.patch.517a0d600d3b@nixpkgs.nixlore.dev>
References: <164043@nixpkgs.nixlore.dev> <164043.patch.517a0d600d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164043#discussion_r1271473520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    chmod +x $out/lib/${binaryName}/${binaryName}
> +
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +       $out/lib/${binaryName}/${binaryName}
> +
> +    makeWrapper $out/lib/${binaryName}/${binaryName} $out/bin/${binaryName} \
> +      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
> +      --prefix PATH : ${lib.makeBinPath [xdg-utils]} \

```suggestion
      --suffix PATH : ${lib.makeBinPath [xdg-utils]} \
```
