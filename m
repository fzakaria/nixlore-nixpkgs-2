From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 18:44:15 +0000
Message-ID: <227753.rc1175660983@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1175619115@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1175619115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1175660983
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        ]);
> +    in
> +    ''
> +      install_name_tool${args} $out/lib/php/extensions/relay.so
> +    ''
> +  else
> +    "") + ''
> +    sed -i "s/00000000-0000-0000-0000-000000000000/aced680f-30e9-40cc-a868-390ead14ba0c/" $out/lib/php/extensions/relay.so

It's a random UUID. It's required as per relay's installation instructions https://relay.so/docs/1.x/installation#6-relay-extension. Would saying that inside as a comment be useful?
