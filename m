From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use nativeBuildInputs with runCommand instead of inlining
Date: Tue, 27 Dec 2022 06:54:54 +0000
Message-ID: <207915.rc1057477777@nixpkgs.nixlore.dev>
In-Reply-To: <207915.rc1057477240@nixpkgs.nixlore.dev>
References: <207915@nixpkgs.nixlore.dev> <207915.rc1057477240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207915#discussion_r1057477777
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -153,16 +157,20 @@ in rec {
> [...]
>        --eval --xml --strict ${./optionsJSONtoXML.nix} \
>        --argstr file ${optionsJSON}/share/doc/nixos/options.json \
>        > "$out"
>    '';
>  
> -  optionsDocBook = pkgs.runCommand "options-docbook.xml" {} ''
> +  optionsDocBook = pkgs.runCommand "options-docbook.xml" {
> +    nativeBuildInputs = [ pkgs.libxslt.bin pkgs.libxslt.bin pkgs.python3Minimal ];

Was included in original commit, forgot to clean it up (even after noticing it myself), oops. Will fix asap, thanks for pointing it out.
