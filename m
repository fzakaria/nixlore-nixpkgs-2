From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:37:45 +0000
Message-ID: <182360.rc939669529@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939669529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cups-pdf.nix b/nixos/tests/cups-pdf.nix
> @@ -0,0 +1,39 @@
> [...]
> +        text = f"test text {name}".upper()
> +        machine.wait_until_succeeds(f"lpstat -v {name}")
> +        machine.succeed(f"su - alice -c 'echo -e \"\n  {text}\" | lp -d {name}'")
> +        # wait until the pdf files are completely produced and readable by alice
> +        machine.wait_until_succeeds(f"su - alice -c 'pdfinfo /var/spool/cups-pdf-{name}/users/alice/*.pdf'")
> +        machine.succeed(f"cp /var/spool/cups-pdf-{name}/users/alice/*.pdf /tmp/{name}.pdf")
> +        machine.copy_from_vm(f"/tmp/{name}.pdf", "")
> +        run(f"${pkgs.imagemagickBig}/bin/convert -density 300 $out/{name}.pdf $out/{name}.jpeg", shell=True, check=True)

Do we really need to use imagemagickBig or is imagemagick enough?
