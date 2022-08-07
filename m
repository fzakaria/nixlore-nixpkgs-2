From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:41:02 +0000
Message-ID: <182360.rc939670061@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939670061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postInstall
> +  '';
> +  # without coreutils, cups-pdf would complain about missing `cp`
> +  preFixup = ''
> +    wrapProgram ${placeholder "out"}/lib/cups/backend/cups-pdf  \
> +        --prefix PATH : "${lib.strings.makeBinPath [ coreutils ]}"
> +  '';
> +  passthru.tests.vmtest = nixosTests.cups-pdf;

```suggestion

  passthru.tests.vmtest = nixosTests.cups-pdf;

```

instead of wrapping we can just replace https://github.com/alexivkin/CUPS-PDF-to-PDF/blob/master/cups-pdf.c#L1029 with ``${coreutils}/bin/cp``.
