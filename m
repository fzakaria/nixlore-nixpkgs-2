From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sat, 09 Oct 2021 10:25:03 +0000
Message-ID: <139472.rc725468700@nixpkgs.nixlore.dev>
In-Reply-To: <139472.rc720813248@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev> <139472.rc720813248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#discussion_r725468700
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

I didn’t get that working with mautrix-signal. mautrix-signal should run as the same user as signald, so it can access attached files, avatars, etc. and also delete them. Using `DynamicUser`, I always ran into some permission problems, also because the data path gets moved into `/var/lib/private/signald`.

**Edit:** And as in the config example in a comment above, I made the user configurable, so I can set signald to run as the mautrix-signal user.
