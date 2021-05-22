From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sublime text 4
Date: Sat, 22 May 2021 19:10:15 +0000
Message-ID: <119351.rc637440264@nixpkgs.nixlore.dev>
In-Reply-To: <119351.rc637433970@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev> <119351.rc637433970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351#discussion_r637440264
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,157 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    makeWrapper "''$${primaryBinary}/${primaryBinary}" "$out/bin/${primaryBinary}"
> +  '' + builtins.concatStringsSep "" (map (binaryAlias: "ln -s $out/bin/${primaryBinary} $out/bin/${binaryAlias}\n") primaryBinaryAliases) + ''
> +    mkdir -p "$out/share/applications"
> +    substitute "''$${primaryBinary}/${primaryBinary}.desktop" "$out/share/applications/${primaryBinary}.desktop" --replace "/opt/${primaryBinary}/${primaryBinary}" "$out/bin/${primaryBinary}"
> +    for directory in ''$${primaryBinary}/Icon/*; do
> +      size=$(basename $directory)

We already iterate over `*` so that will not help, unless we use the ultra ugly `find | read` hack.
