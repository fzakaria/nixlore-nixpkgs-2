From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC/WiP] Init keylime and its services
Date: Sun, 22 Oct 2023 21:32:16 +0000
Message-ID: <255540.rc1367972751@nixpkgs.nixlore.dev>
In-Reply-To: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev> <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540#discussion_r1367972751
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/keylime.nix b/nixos/modules/services/security/keylime.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +      users.users.keylime = {
> +        description = "Keylime user";
> +        extraGroups = [ "${cfg.group}" ];
> +        isSystemUser = true;
> +      };
> +
> +      users.groups.${cfg.group} = {};

While I don't think there's any documentation saying this, I believe it's common not to create groups dynamically like this.

While you could make an argument that it makes it more fault tolerant in case the user forgot to declare the group, I'd rather the config throw an error at me than letting it silently go through. I think most of the cases where the group doesn't exist, it's either due to an error or a typo.
