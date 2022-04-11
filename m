From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Mon, 11 Apr 2022 20:25:27 +0000
Message-ID: <166601.rc847707037@nixpkgs.nixlore.dev>
In-Reply-To: <166601.rc847629710@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.rc847629710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r847707037
X-GitHub-Login: lassulus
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

Alright. Migrating state could be complicated. I guess a privileged ExecStartPre would be the right way
