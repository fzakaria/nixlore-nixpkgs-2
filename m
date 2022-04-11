From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Mon, 11 Apr 2022 18:52:31 +0000
Message-ID: <166601.rc847638436@nixpkgs.nixlore.dev>
In-Reply-To: <166601.rc847629710@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.rc847629710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r847638436
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/tahoe/utils.nix b/nixos/modules/services/network-filesystems/tahoe/utils.nix
> @@ -0,0 +1,209 @@
> [...]
> +      group = groupName kind name;
> +    }
> +  );
> +
> +  # Like mkUsers, but for group configuration.
> +  mkGroups = kind: nodes: forEach nodes (name: cfg:
> +    nameValuePair (groupName kind name) { }
> +  );

systemd DynamicUsers?  We could, and I would like to - ideally as a follow-up.  I currently do not know how to manage the state upgrade that this will require (the service currently places data in /var/db; as I understand it, `DynamicUser` will require the state to be in `/var/lib` instead).
