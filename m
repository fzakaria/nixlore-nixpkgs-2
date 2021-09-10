From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-facebook: init at 0.3.1
Date: Fri, 10 Sep 2021 17:11:05 +0000
Message-ID: <136716.rc706342523@nixpkgs.nixlore.dev>
In-Reply-To: <136716.rc706262108@nixpkgs.nixlore.dev>
References: <136716@nixpkgs.nixlore.dev> <136716.rc706262108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136716#discussion_r706342523
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    unpaddedbase64
> +    yarl
> +  ] ++ lib.optional enableSystemd systemd;
> +
> +  doCheck = false;
> +
> +  prePatch = ''
> +    sed -ie 's/^asyncpg.*/asyncpg>=0.20/' requirements.txt

The ^ makes it fairly precise. Upstream for some reason sets max versions but I can ask them to reconsider that. They really recommend virtuanlenv so I don't know if they will be receptive.
