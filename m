From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Mon, 09 Nov 2020 16:35:55 +0000
Message-ID: <103138.rc519949545@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc519452112@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc519452112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519949545
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
> @@ -0,0 +1,135 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users = {
> +      users."${cfg.user}" = {
> +        description = "Pleroma user";
> +        home = "/var/lib/pleroma";

> While I hate it not being configurable it also ensures that there is a defined set of directories that are being mutated by a daemon (and I do not have to guess or read more docs).

Except in practice, it's not like that at all because you basically cannot know where data is stored if you can neither configure it nor want to look at source and docs. So in the end, you'll have to read the source code of at least the module to find out if it actually does what you expect it to do, or roll the dice on whether your backups, storage / disk monitoring is actually doing something or if you're just lucky enough never to notice.
