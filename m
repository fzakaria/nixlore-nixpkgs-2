From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC/WiP] Init keylime and its services
Date: Sun, 22 Oct 2023 21:17:31 +0000
Message-ID: <255540.rc1367971094@nixpkgs.nixlore.dev>
In-Reply-To: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev> <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540#discussion_r1367971094
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/keylime-agent.nix b/nixos/modules/services/security/keylime-agent.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    users.users.keylime = {
> +      description = "Keylime user";
> +      group = "${cfg.group}";
> +      isSystemUser = true;
> +    };
> +
> +    users.groups.tss = {};

Even if we don't end up using `DynamicUser`, these should definitely be behind an `mkIf`

```suggestion
    users.users.keylime = mkIf (cfg.user == "keylime") {
      description = "Keylime user";
      group = "${cfg.group}";
      isSystemUser = true;
    };

    users.groups.tss = mkif (cfg.group == "tss") {};
```
