From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alfis: Add support for GUI dialogs
Date: Mon, 08 Nov 2021 15:24:01 +0000
Message-ID: <144635.rc744830441@nixpkgs.nixlore.dev>
In-Reply-To: <144635.patch.01537c17e114@nixpkgs.nixlore.dev>
References: <144635@nixpkgs.nixlore.dev> <144635.patch.01537c17e114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144635#discussion_r744830441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -27,10 +26,16 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = lib.optional (withGui && stdenv.isLinux) webkitgtk
>      ++ lib.optionals (withGui && stdenv.isDarwin) [ Cocoa WebKit ];
>  
> +  postInstall = lib.optionalString (withGui && stdenv.isLinux) ''
> +    cp $out/bin/alfis{,_unwrapped}
> +    makeWrapper $out/bin/alfis{_unwrapped,} \
> +      --prefix PATH : ${lib.makeBinPath [ dialog ]}

```suggestion
    makeWrapper $out/bin/alfis \
      --prefix PATH : ${lib.makeBinPath [ dialog ]}
```

You are sure that you have this diff?

We use this exact syntax in many places in nixpkgs https://github.com/NixOS/nixpkgs/blob/2e435a34d5bf50cda3883bdb07d6dd03f899b54c/pkgs/applications/audio/ardour/default.nix#L168-L169
