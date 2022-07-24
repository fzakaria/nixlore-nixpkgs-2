From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: Mark as broken, missing php 8 support
Date: Sun, 24 Jul 2022 15:28:25 +0000
Message-ID: <182557.rc928275017@nixpkgs.nixlore.dev>
In-Reply-To: <182557.patch.0434c8fbaa14@nixpkgs.nixlore.dev>
References: <182557@nixpkgs.nixlore.dev> <182557.patch.0434c8fbaa14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182557#discussion_r928275017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/invoiceplane/default.nix b/pkgs/servers/web-apps/invoiceplane/default.nix
> @@ -16,28 +16,31 @@ stdenv.mkDerivation rec {
> [...]
> +    # Fix CVE-2021-29022, full path disclosure
> +    # Should be included in a later release > 1.5.11
> +    # https://github.com/NixOS/nixpkgs/issues/166655
> +    # https://github.com/InvoicePlane/InvoicePlane/pull/739
> +    (fetchpatch {
> +      url = "https://github.com/InvoicePlane/InvoicePlane/commit/694ba97d6e207bd4357ce4d2992601f0320f69fe.patch";
> +      sha256 = "sha256-6ksJjW6awr3lZsDRxa22pCcRGBVBYyV8+TbhOp6HBq0=";
> +      name = "cve-2021-29022-fix.patch"

```suggestion
      name = "cve-2021-29022-fix.patch";
```
