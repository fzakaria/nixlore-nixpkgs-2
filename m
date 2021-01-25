From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Mon, 25 Jan 2021 23:47:28 +0000
Message-ID: <109393.rc564119493@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564119493
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,78 @@
> [...]
> +          "${pkgs.bee-clef}/share/bee-clef/clef-service start"
> +        ];
> +        ExecStop = [
> +          "" # this hides/overrides what's in the original entry
> +          "${pkgs.bee-clef}/share/bee-clef/clef-service stop"
> +        ];
> +        # NOTE this would create the dir with the wrong permissions
> +        #StateDirectory = "${cfg.data-dir}";

`StateDirectory` can only create directories under `/var/lib`. You pass `StateDirectory` the name of a folder and it will be created under `/var/lib`. Permissions can be specified via `StateDirectoryMode`. See [details](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=).
