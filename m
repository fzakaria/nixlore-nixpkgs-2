From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alfis: Add support for GUI dialogs
Date: Thu, 04 Nov 2021 21:58:04 +0000
Message-ID: <144635.rc743232024@nixpkgs.nixlore.dev>
In-Reply-To: <144635.patch.01537c17e114@nixpkgs.nixlore.dev>
References: <144635@nixpkgs.nixlore.dev> <144635.patch.01537c17e114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144635#discussion_r743232024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -27,10 +26,16 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = lib.optional (withGui && stdenv.isLinux) webkitgtk
>      ++ lib.optionals (withGui && stdenv.isDarwin) [ Cocoa WebKit ];
>  
> +  postInstall = lib.optionalString (withGui && stdenv.isLinux) ''
> +    cp $out/bin/alfis{,_unwrapped}
> +    makeWrapper $out/bin/alfis{_unwrapped,} \

```suggestion
    makeWrapper $out/bin/alfis \
```
Isn't the auto generated unwrapped name enough?
