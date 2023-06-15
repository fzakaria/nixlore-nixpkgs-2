From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.15 -> 1.9.2
Date: Thu, 15 Jun 2023 00:11:59 +0000
Message-ID: <233324.rc1230288650@nixpkgs.nixlore.dev>
In-Reply-To: <233324.patch.7270d4cb49df@nixpkgs.nixlore.dev>
References: <233324@nixpkgs.nixlore.dev> <233324.patch.7270d4cb49df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233324#discussion_r1230288650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -122,18 +123,18 @@ let
> [...]
>    # daemon, plug-ins and libfwupdplugin go to out
>    # CLI programs go to out
>    outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
>  
>    src = fetchFromGitHub {
> -    owner = "fwupd";
> -    repo = "fwupd";
> +    owner = finalAttrs.pname;

Please refer this hunk. Is pname gets appended then the fod can no longer be build.
