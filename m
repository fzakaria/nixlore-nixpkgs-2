From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lcrq,librecast,lcsync}: init at {0.1.0, 0.7-RC3, 0.2.1}
Date: Thu, 17 Aug 2023 20:31:31 +0000
Message-ID: <248437.rc1297709328@nixpkgs.nixlore.dev>
In-Reply-To: <248437.rc1295303401@nixpkgs.nixlore.dev>
References: <248437@nixpkgs.nixlore.dev> <248437.rc1295303401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248437#discussion_r1297709328
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://codeberg.org/librecast/lcrq/src/tag/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "Librecast RaptorQ library.";
> +    homepage = "https://librecast.net/lcrq.html";
> +    license = [ lib.licenses.gpl2 lib.licenses.gpl3 ];
> +    maintainers = with lib.maintainers; [ albertchae aynish DMills27 jasonodoom jleightcap ];
> +    platforms = lib.platforms.gnu;

This should definitely go upstream, but maybe try

```nix
postPatch = lib.optionalString stdenv.isDarwin ''
  substituteInPlace src/Makefile.in \
    --replace .so .dylib \
    --replace -soname -install_name
'';
```
