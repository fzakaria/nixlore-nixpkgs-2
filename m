From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Mon, 25 Apr 2022 13:42:49 +0000
Message-ID: <110962.rc857642328@nixpkgs.nixlore.dev>
In-Reply-To: <110962.rc857048275@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.rc857048275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r857642328
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      of features. `nb` is flexible.
> +    '';
> +    homepage = "https://xwmx.github.io/nb/";
> +    license = licenses.agpl3Plus;
> +    maintainers = [ maintainers.toonn ];
> +    platforms = platforms.all;
> +  };
> +}

Do we need to wrap it separately? I think you can invoke it as a subcommand and it's a pretty generic name to claim.

I'm not really sure about the optional deps. They were atrociously badly documented when I last looked into this, most weren't actually mentioned anywhere in the docs. They're not build-time dependencies and `nb` simply picks them up from the environment if they're present so I don't think we should burden ourselves maintaining a potentially volatile list of deps.
