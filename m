From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Thu, 16 Jul 2020 11:08:27 +0000
Message-ID: <92220.rc455707390@nixpkgs.nixlore.dev>
In-Reply-To: <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r455707390
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/molly-brown.nix b/nixos/modules/services/web-servers/molly-brown.nix
> @@ -0,0 +1,132 @@
> [...]
> +        Path to TLS certificate. An ACME certificate and key may be
> +        shared with an HTTP server, but only if molly-brown has
> +        permissions allowing it to read such keys.
> +
> +        As an example:
> +        <programlisting>
> +        security.acme.certs."example.com".allowKeysForGroup = true;
> +        users.users.molly-brown.extraGroups =

```suggestion
        systemd.services.molly-brown.serviceConfig.SupplementaryGroups =
          [ config.security.acme.certs."example.com".group ];
```

I'm 99% sure using `DynamicUser` with `SupplementaryGroups` works, but I would feel a little bit better if you did a quick test if you don't mind...
