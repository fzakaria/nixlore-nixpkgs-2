From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Mon, 08 Aug 2022 18:08:50 +0000
Message-ID: <182360.rc940521856@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc939669529@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc939669529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r940521856
X-GitHub-Login: Yarny0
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

imagemagick (not big) is failing, apparently due to missing ghostscript support.  I added a comment about that.
