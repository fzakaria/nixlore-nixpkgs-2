From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: expose dbus
Date: Wed, 08 Mar 2023 12:14:35 +0000
Message-ID: <218530.rc1129336937@nixpkgs.nixlore.dev>
In-Reply-To: <218530.patch.d8d8b55e7dcc@nixpkgs.nixlore.dev>
References: <218530@nixpkgs.nixlore.dev> <218530.patch.d8d8b55e7dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218530#discussion_r1129336937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -325,5 +333,25 @@ in
> [...]
> +          <policy context="default">
> +            <allow send_destination="net.sourceforge.mumble.murmur"/>
> +            <allow receive_sender="net.sourceforge.mumble.murmur"/>
> +          </policy>
> +        </busconfig>
> +      '';
> +      destination = "/share/dbus-1/system.d/murmur.conf";
> +    })];

I think this would better fit into the package itself, maybe in passthru or an extra output
