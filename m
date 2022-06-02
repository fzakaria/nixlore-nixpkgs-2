From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 18:15:57 +0000
Message-ID: <173937.rc888257218@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888157097@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888157097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888257218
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

~~So how is the user.. used? Does it drop into it with a setuid binary or something? ~~

Oh. D-Bus.

> I'm not sure how the link you gave me applies here

Well if this `openvpn` (maybe it should be called `openvpn3` if possible to customize) user stores files on the filesystem and you lose/remove `/var/lib/nixos` then suddenly the UID will be unknown.
