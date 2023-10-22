From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC/WiP] Init keylime and its services
Date: Sun, 22 Oct 2023 21:13:02 +0000
Message-ID: <255540.rc1367970471@nixpkgs.nixlore.dev>
In-Reply-To: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev> <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540#discussion_r1367970471
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/keylime-agent.nix b/nixos/modules/services/security/keylime-agent.nix
> @@ -0,0 +1,83 @@
> [...]
> +        description = lib.mdDoc "User which runs keylime.";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "tss";
> +        description = lib.mdDoc "Group which runs keylime.";
> +      };

I know this tends to break some services, but have you experimented with running this as `DynamicUser`? It doesn't seem to have any socket stuff going on so it would be great if this is possible.
