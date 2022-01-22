From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 05:46:08 +0000
Message-ID: <156113.rc790107279@nixpkgs.nixlore.dev>
In-Reply-To: <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.patch.187f9cc6f627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790107279
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -0,0 +1,119 @@
> [...]
> +      environmentFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        example = "/etc/secrets/rmfakecloud.env";
> +        description = ''
> +          Path to an environment file.
> +          This can be used to securely store tokens and secrets outside of the
> +          world-readable Nix store.

The description above is fine, but unexperience users may have troubles figuring out what permissions to put on this file. As a user, I would love to see a message telling me I should apply 0400 and owner root to this file.

```suggestion
          Path to an environment file.
          This can be used to securely store tokens and secrets outside of the
          world-readable Nix store.
          Since this file is read by systemd, it may have permission 0400 and owned by root.
```
