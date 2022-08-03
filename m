From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paros: init at 3.2.13
Date: Wed, 03 Aug 2022 18:21:34 +0000
Message-ID: <185031.rc937001330@nixpkgs.nixlore.dev>
In-Reply-To: <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
References: <185031@nixpkgs.nixlore.dev> <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185031#discussion_r937001330
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/paros/default.nix b/pkgs/tools/security/paros/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share
> +    cp -r paros $out/share/${pname}
> +    makeWrapper ${jre8}/bin/java $out/bin/${pname} \
> +      --chdir "$out/share/${pname}" \
> +      --add-flags "-jar $out/share/${pname}/paros.jar"

This probably should go to `postFixup`.
