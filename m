From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 01:19:25 +0000
Message-ID: <109393.rc564149749@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc564119493@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc564119493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564149749
X-GitHub-Login: attila-lendvai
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

which means that it's not useful for us if the user is allowed to specify any data-dir... i'll delete the comment.
