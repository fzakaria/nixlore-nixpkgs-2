From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Sun, 27 Aug 2023 18:21:35 +0000
Message-ID: <245340.rc1306703950@nixpkgs.nixlore.dev>
In-Reply-To: <245340.rc1276729676@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.rc1276729676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1306703950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/default.nix b/pkgs/applications/editors/jupyter-kernels/iruby/default.nix
> @@ -2,16 +2,41 @@
> [...]
> +      maintainers = with lib.maintainers; [ costrouc thomasjm ];
> +      platforms   = lib.platforms.unix;
> +    };
> +  };
> +
> +in
> +
> +app.overrideAttrs (oldAttrs: {

we normally solve that by assigning the builder command to a variable in a let in and then use that straight in there without an override
