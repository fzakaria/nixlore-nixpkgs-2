From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Wed, 19 Oct 2022 21:39:44 +0000
Message-ID: <182360.rc999957883@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r999957883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cups-pdf.nix b/nixos/tests/cups-pdf.nix
> @@ -0,0 +1,40 @@
> [...]
> +        text = f"test text {name}".upper()
> +        machine.wait_until_succeeds(f"lpstat -v {name}")
> +        machine.succeed(f"su - alice -c 'echo -e \"\n  {text}\" | lp -d {name}'")
> +        # wait until the pdf files are completely produced and readable by alice
> +        machine.wait_until_succeeds(f"su - alice -c 'pdfinfo /var/spool/cups-pdf-{name}/users/alice/*.pdf'")
> +        machine.succeed(f"cp /var/spool/cups-pdf-{name}/users/alice/*.pdf /tmp/{name}.pdf")
> +        machine.copy_from_vm(f"/tmp/{name}.pdf", "")
> +        run(f"${lib.makeBinPath [ pkgs.imagemagickBig ]}/convert -density 300 $out/{name}.pdf $out/{name}.jpeg", shell=True, check=True)

```suggestion
        run(f"${pkgs.imagemagickBig}/bin/convert -density 300 $out/{name}.pdf $out/{name}.jpeg", shell=True, check=True)
```
Do we really need imagemagickBig? Or could we use a smaller variant?
