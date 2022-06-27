From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Mon, 27 Jun 2022 16:07:15 +0000
Message-ID: <178893.rc907552337@nixpkgs.nixlore.dev>
In-Reply-To: <178893.rc907087057@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev> <178893.rc907087057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#discussion_r907552337
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  # Use XDG-ish dirs for configuration. Maybe more than these needed.
> +  makeWrapperArgs = [
> +      "--set-default GAMUSERCONFIGDIR '~/.config/gam'"
> +      "--set-default GAMCACHEDIR '~/.cache/gam'"
> +      "--set-default GAMDRIVEDIR '~/'"
> +    ];

I tried that. But `makeWapper` evaluates shell variables at build time and single quotes the vars in the wrapper, thus they wouldn't get expanded. I may consider patching the source to read the XDG env vars, but would like to avoid that.
