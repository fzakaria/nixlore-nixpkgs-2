From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: allow users to change configuration via /etc
Date: Sun, 15 Aug 2021 13:41:33 +0000
Message-ID: <134123.rc689091757@nixpkgs.nixlore.dev>
In-Reply-To: <134123.patch.30ee7382cd13@nixpkgs.nixlore.dev>
References: <134123@nixpkgs.nixlore.dev> <134123.patch.30ee7382cd13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134123#discussion_r689091757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
>      ./0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
>    ];
>  
> +  postPatch = "substituteInPlace Makefile.am --replace 'dist_conf_DATA += plugins/phonesim.conf' ''";

```suggestion
  postPatch = ''
    substituteInPlace Makefile.am --replace "dist_conf_DATA += plugins/phonesim.conf" ""
  '';
```
