From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Tue, 27 Dec 2022 03:50:33 +0000
Message-ID: <207453.rc1057424491@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057424491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/linuxdoc-tools/default.nix b/pkgs/tools/text/sgml/linuxdoc-tools/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    substituteInPlace Makefile \
> +      --replace "COMMAND=linuxdoc" "COMMAND=$out/bin/linuxdoc" \
> +      ${lib.optionalString (!withLatex) "--replace '.tex .dvi .ps .pdf' ''"}
> +    make
> +    popd
> +  '';
> +
> +  nativeBuildInputs = [ gnumake flex which makeWrapper ];

```suggestion
  nativeBuildInputs = [ flex which makeWrapper ];
```
part of stdenv
