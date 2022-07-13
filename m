From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Wed, 13 Jul 2022 16:38:22 +0000
Message-ID: <181300.rc920291010@nixpkgs.nixlore.dev>
In-Reply-To: <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r920291010
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mkdir -p $out/share/man/man1
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m644 warpd.1.gz $out/share/man/man1/
> +    install -m755 bin/warpd $out/bin/
> +  '';

It would be easier to use [install phase from the Makefile](https://github.com/rvaiya/warpd/blob/v1.3.2/Makefile#L62-L64) and just pass the correct PREFIX. This could be done like so:
```nix
  makeFlags = [ "PREFIX=$(out)" ];
```
