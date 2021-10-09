From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sat, 09 Oct 2021 19:51:38 +0000
Message-ID: <139472.rc725529556@nixpkgs.nixlore.dev>
In-Reply-To: <139472.rc720813248@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev> <139472.rc720813248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#discussion_r725529556
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/signald.nix b/nixos/modules/services/misc/signald.nix
> @@ -0,0 +1,102 @@
> [...]
> +    enable = mkEnableOption ''
> +      start the signald service with the socket at
> +      /run/signald/signald.sock
> +    '';
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = defaultUser;

But mautrix-signal won’t have write permissions then, which it uses to delete attached files after fetching them. IIRC the `avatars` folder was even generated with `drwx------` permissions for me, so it couldn’t access that.
So, my conclusion was, mautrix-signal and signald should just run as the same user :)
