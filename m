From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Fri, 04 Nov 2022 13:33:26 +0000
Message-ID: <199040.rc1014027800@nixpkgs.nixlore.dev>
In-Reply-To: <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1014027800
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -585,6 +618,32 @@ in {
> [...]
>  
> +    systemd.services.mastodon-media-auto-remove = lib.mkIf cfg.mediaAutoRemove.enable {
> +      description = "Mastodon media auto remove";
> +      environment = env;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        # Remove remote media attachments and preview cards older than one month.
> +        ExecStart = let

I also think you should use `script =` here instead of `ExecStart`. It makes the `writeShellScriptBin` call redundant (and even has the neat property of being composable).
