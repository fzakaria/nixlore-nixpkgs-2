From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 13:46:28 +0000
Message-ID: <162808.rc892401923@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889528079@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889528079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892401923
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +    services.schleuder = {
> +      enable = true;
> +      #extraSettingsFile = "/run/secrets/schleuder_api_keys.yml";
> +      lists = [ "security@${domain}" ];
> +      settings.api = {
> +        tls_cert_file = "${certs.${domain}.cert}";
> +        tls_key_file = "${certs.${domain}.key}";
> +        valid_api_keys = [ "fnord" ];

I've added assertions for the obvious secrets _not_ to be defined in NixOS config, as well as implementing and using the `extraSettingsFile` mechanism in the test.
