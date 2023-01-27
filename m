From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Fri, 27 Jan 2023 10:50:22 +0000
Message-ID: <210075.rc1088822274@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1088543271@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1088543271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1088822274
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, findutils
> +, glibc
> +, gnugrep
> +, gnused
> +, gnutar
> +, gzip
> +, kbd
> +, lvm2

Yeah I thought about it already and decided to remove most of them to reduce closure size of the package, since I was going to change the DRACUT_PATH var to use `--suffix` and downstream packages/modules could easily wrap it with other requirements. I just haven't gotten around to it so assistance would be helpful :)

I mostly had them there to test if initrd generation even worked at all from the package (which surprisingly it sorta did, but still would need tons of conf to have it use stuff from the nix store)
