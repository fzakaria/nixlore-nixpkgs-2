From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovftool: 4.4.1-16812187 -> 4.5.0-20459872
Date: Mon, 06 Feb 2023 22:19:24 +0000
Message-ID: <214663.rc1097979114@nixpkgs.nixlore.dev>
In-Reply-To: <214663.patch.b11de88b221e@nixpkgs.nixlore.dev>
References: <214663@nixpkgs.nixlore.dev> <214663.patch.b11de88b221e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214663#discussion_r1097979114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -58,29 +19,20 @@ let
> [...]
> -      postUnpackHash = "16vyyzrmryi8b7mrd6nxnhywvvj2pw0ban4qfiqfahw763fn6971";
> +    "x86_64-linux" = rec {
> +      filename = "VMware-ovftool-${version}-lin.x86_64.zip";
> +      url = "${baseUrl}/f87355ff-f7a9-4532-b312-0be218a92eac/b2916af6-9f4f-4112-adac-49d1d6c81f63/${filename}";
> +      sha256 = "1fkm18yfkkm92m7ccl6b4nxy5lagwwldq56b567091a5sgad38zw";
> +      unpackPhase = ovftoolZipUnpackPhase;
>      };
>    };

This needs a or throw unsupported system otherwise eval fails on other platforms.
