From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 16:29:21 +0000
Message-ID: <173937.rc888157097@nixpkgs.nixlore.dev>
In-Reply-To: <173937.r993832242@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.r993832242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888157097
X-GitHub-Login: ckiee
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

Why do you need this user? Please check out [the comment in `/nixos/modules/misc/ids.nix`](https://github.com/nixos/nixpkgs/blob/bc4b9eef3ce3d5a90d8693e8367c9cbfc9fc1e13/nixos/modules/misc/ids.nix#L4) and see what to do.
