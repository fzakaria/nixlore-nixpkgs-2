From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Mon, 16 May 2022 15:58:14 +0000
Message-ID: <172237.rc873898193@nixpkgs.nixlore.dev>
In-Reply-To: <172237.rc873200974@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.rc873200974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r873898193
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    maintainers = with maintainers; [ cole-h grahamc ];
> +    # Don't edit the docbook xml directly, edit the md and generate it:
> +    # `pandoc external.md -t docbook --top-level-division=chapter --extract-media=media -f markdown+smart > external.xml`
> +    doc = ./external.xml;
> +  };
> +
> +  options.boot.loader.external = {

They'd be able to use bootspec and wouldn't need to use the "external" option. Every generation gets the bootspec file. This is defining the interface to how to specify an external bootloader. I think they can cohabitate via this option?
