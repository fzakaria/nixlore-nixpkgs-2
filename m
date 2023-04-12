From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.invoicegenerator: init at 1.1.0
Date: Wed, 12 Apr 2023 16:11:36 +0000
Message-ID: <225872.rc1164355278@nixpkgs.nixlore.dev>
In-Reply-To: <225872.rc1164251173@nixpkgs.nixlore.dev>
References: <225872@nixpkgs.nixlore.dev> <225872.rc1164251173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225872#discussion_r1164355278
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoicegenerator/default.nix b/pkgs/development/python-modules/invoicegenerator/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-NrsDeABxaKaEF7RdPH3Kj0eyzgm087qgv0otiyGkYgQ=";
> +  };
> +
> +  # Remove dependency: qrplatba
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "\"qrplatba>=0.3.3\"," ""
> +  '';

It seems to me that this package is called when `pdf.gen("invoice.pdf", generate_qr_code=True)`. (https://github.com/by-cx/InvoiceGenerator/blob/a0a33798ddcc84a69282c4c5d7429b880d7b53e2/InvoiceGenerator/pdf.py#L134-L135)
However, I am not sure since I have not used this package.
