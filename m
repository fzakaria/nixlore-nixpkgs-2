From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj430w-cupswrapper: init at 3.0.0-1
Date: Wed, 28 Sep 2022 22:31:06 +0000
Message-ID: <123305.rc982912621@nixpkgs.nixlore.dev>
In-Reply-To: <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
References: <123305@nixpkgs.nixlore.dev> <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305#discussion_r982912621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj430wlpr/default.nix b/pkgs/misc/cups/drivers/mfcj430wlpr/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    mkdir -p $out/lib/cups/filter/
> +    ln -s $out/opt/brother/Printers/mfcj430w/lpd/filtermfcj430w $out/lib/cups/filter/brother_lpdwrapper_mfcj430w
> +
> +    wrapProgram $out/opt/brother/Printers/mfcj430w/lpd/psconvertij2 \
> +    --prefix PATH ":" ${ lib.makeBinPath [ gnused coreutils gawk ] }
> +
> +    wrapProgram $out/opt/brother/Printers/mfcj430w/lpd/filtermfcj430w \
> +    --prefix PATH ":" ${ lib.makeBinPath [ ghostscript a2ps file gnused coreutils ] }

```suggestion
      --prefix PATH ":" ${lib.makeBinPath [ gnused coreutils gawk ]}

    wrapProgram $out/opt/brother/Printers/mfcj430w/lpd/filtermfcj430w \
      --prefix PATH ":" ${lib.makeBinPath [ ghostscript a2ps file gnused coreutils ]}
```
