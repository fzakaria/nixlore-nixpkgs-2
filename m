From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Tue, 21 Mar 2023 23:43:45 +0000
Message-ID: <222376.rc1144093095@nixpkgs.nixlore.dev>
In-Reply-To: <222376.rc1143990843@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev> <222376.rc1143990843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#discussion_r1144093095
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -972,6 +972,15 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-kh1wv7cuWCC1rP0WBQW95pFg53gZTakqGoMIDMDSmt0="
>    },
> +  "scalr": {
> +    "hash": "sha256-you7ohHHLbTAzwkEiErPSgf8Ppuw+EoZ+CDfOi35J4w=",
> +    "homepage": "https://registry.scalr.io/scalr/scalr",

Not very easily. The packaging, scripts/automation assume or hardcode registry.terraform.io in multiple places, also other registries all seem to be just different enough that that they each require special handling.

TBH I'm not enthusiastic about adding support for other registries, it is rather a maintenance burden, especially when they only seem to host a single provider.

cc @zimbatm
