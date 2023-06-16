From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:41:26 +0000
Message-ID: <237824.rc1231963845@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231559339@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231559339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231963845
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,136 @@
> [...]
> +          EOF
> +        ''}
> +
> +        # Setup user-mapping.xml
> +        ${lib.optionalString (cfg.userMapping != "") ''
> +          cat << EOF > ${cfg.baseDir}/user-mapping.xml
> +          ${cfg.userMapping}
> +          EOF

I think I did it, now I need to handle the `cfg.baseDir` correctly.
