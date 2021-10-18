From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc-key-to-qr-code-gif: 20180613 -> 20200304
Date: Mon, 18 Oct 2021 18:59:38 +0000
Message-ID: <142115.rc731227947@nixpkgs.nixlore.dev>
In-Reply-To: <142115.patch.310f3d01313b@nixpkgs.nixlore.dev>
References: <142115@nixpkgs.nixlore.dev> <142115.patch.310f3d01313b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142115#discussion_r731227947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix b/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix
> @@ -19,21 +21,13 @@ stdenv.mkDerivation {
> [...]
> -    ] ++ lib.optional testQR [
> -      ''--replace "hash zbarimg" "true"'' # hash does not work on NixOS
> -      ''--replace "$(zbarimg --raw" "$(${zbar.out}/bin/zbarimg --raw"''
> -    ];
> -  in ''
> -    substituteInPlace asc-to-gif.sh ${lib.concatStringsSep " " substitutions}
> -  '';
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
