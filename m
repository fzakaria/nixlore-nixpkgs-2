From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Sun, 01 Dec 2024 17:41:47 +0000
Message-ID: <243137.rc1864965258@nixpkgs.nixlore.dev>
In-Reply-To: <243137.patch.ba56fdb08fb7@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.patch.ba56fdb08fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1864965258
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libopenblt/package.nix b/pkgs/by-name/li/libopenblt/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cd ./Host/Source/LibOpenBLT/
> +  '';
> +
> +  installPhase = ''
> +    cd $srcDirPwd
> +    install -D "Host/libopenblt.so" "$out/lib/libopenblt.so"
> +    install -D "Host/Source/LibOpenBLT/openblt.h" "$out/include/openblt.h"
> +  '';

```suggestion
  installPhase = ''
    cd $srcDirPwd
    runHook preInstall
    install -D "Host/libopenblt.so" "$out/lib/libopenblt.so"
    install -D "Host/Source/LibOpenBLT/openblt.h" "$out/include/openblt.h"
    runHook postInstall
  '';
```
