From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: unbreak on darwin
Date: Fri, 08 Jul 2022 12:02:20 +0000
Message-ID: <180669.rc916750562@nixpkgs.nixlore.dev>
In-Reply-To: <180669.patch.e7575622c084@nixpkgs.nixlore.dev>
References: <180669@nixpkgs.nixlore.dev> <180669.patch.e7575622c084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180669#discussion_r916750562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
> @@ -25,6 +25,12 @@ mkDerivation rec {
>      done
>    '';
>  
> +  # rewrite library path
> +  postInstall = if stdenv.isDarwin then ''
> +    install_name_tool -change libwkhtmltox.0.dylib $out/lib/libwkhtmltox.0.dylib $out/bin/wkhtmltopdf
> +    install_name_tool -change libwkhtmltox.0.dylib $out/lib/libwkhtmltox.0.dylib $out/bin/wkhtmltoimage
> +  '' else "";

```suggestion
  postInstall = lib.optionalString stdenv.isDarwin ''
    install_name_tool -change libwkhtmltox.0.dylib $out/lib/libwkhtmltox.0.dylib $out/bin/wkhtmltopdf
    install_name_tool -change libwkhtmltox.0.dylib $out/lib/libwkhtmltox.0.dylib $out/bin/wkhtmltoimage
  '';
```
