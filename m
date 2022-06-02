From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 18:46:14 +0000
Message-ID: <173937.rc888279822@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888157097@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888157097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888279822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn3.nix b/nixos/modules/services/networking/openvpn3.nix
> @@ -0,0 +1,34 @@
> [...]
> +    ];
> +
> +    users.users.openvpn = {
> +      isSystemUser = true;
> +      group = "openvpn";
> +    };
> +
> +    users.groups.openvpn = {};

They mention the hardcoded user multiple times so I don't think we can easily change it.

I also don't think we need to hardcode the id if it is not hardcoded somewhere in code. If ``/var/lib/nixos`` gets deleted then it has a new id.

Also since it uses DBus I don't think we can use DynamicUser.
