From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 00:11:47 +0000
Message-ID: <91291.rc572467042@nixpkgs.nixlore.dev>
In-Reply-To: <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r572467042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openlp/default.nix b/pkgs/applications/misc/openlp/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +let
> +  # optional packages
> +  pdfViewer = if isNull mupdf then ghostscript else mupdf;
> +  libreofficePath = "${libreoffice-unwrapped}/lib/libreoffice/program";
> +
> +  # lib functions
> +  inherit (stdenv.lib.lists) optional optionals;

```suggestion
  inherit (lib.lists) optional optionals;
```
