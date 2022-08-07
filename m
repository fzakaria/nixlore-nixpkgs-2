From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:39:54 +0000
Message-ID: <182360.rc939669834@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939669834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -D --target-directory=${placeholder "out"}/lib/cups/backend cups-pdf
> +    install -D --target-directory=${placeholder "out"}/etc/cups --mode=0644 cups-pdf.conf
> +    install -D --target-directory=${placeholder "out"}/share/cups/model --mode=0644 *.ppd
> +    runHook postInstall
> +  '';
> +  # without coreutils, cups-pdf would complain about missing `cp`

```suggestion
  '';

  installPhase = ''
    runHook preInstall
    install -D -t $out/lib/cups/backend cups-pdf
    install -Dm644 -t $out/etc/cups cups-pdf.conf
    install -Dm644 -t $out/share/cups/model *.ppd
    runHook postInstall
  '';

  # without coreutils, cups-pdf would complain about missing `cp`
```
