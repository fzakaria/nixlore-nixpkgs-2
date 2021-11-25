From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-protocols: init at unstable-2021-11-01
Date: Thu, 25 Nov 2021 21:12:51 +0000
Message-ID: <147296.rc757128178@nixpkgs.nixlore.dev>
In-Reply-To: <147296.rc757126330@nixpkgs.nixlore.dev>
References: <147296@nixpkgs.nixlore.dev> <147296.rc757126330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147296#discussion_r757128178
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    make check
> +  '';
> +
> +  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];

Fixed:

```shell
[nix-shell:~/projects/nixpkgs]$ cat /nix/store/kh97lz3xvbgbbdz61c2qqbwri0jk9cd6-wlr-protocols-unstable-2021-11-01/share/pkgconfig/wlr-protocols.pc
prefix=/nix/store/kh97lz3xvbgbbdz61c2qqbwri0jk9cd6-wlr-protocols-unstable-2021-11-01
datarootdir=${prefix}/share
pkgdatadir=${datarootdir}/wlr-protocols

Name: wlroots Wayland protocols
Description: Wayland protocol files
Version: 1.0

```
