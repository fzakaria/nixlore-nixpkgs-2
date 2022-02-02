From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Wed, 02 Feb 2022 11:38:41 +0000
Message-ID: <156565.rc797519043@nixpkgs.nixlore.dev>
In-Reply-To: <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r797519043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +      --replace ${libzbar_name} ${zbar.lib}/lib/libzbar${stdenv.hostPlatform.extensions.sharedLibrary}
> +  '' else ''
> +    sed -i '/qdarkstyle/d' contrib/requirements/requirements.txt
> +  '');
> +
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    # Despite setting usr_share above, these files are installed under
> +    # $out/nix ...

```suggestion
    # Despite setting usr_share above, these files are installed under $out/nix ...
```
