From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Sat, 15 May 2021 14:44:08 +0000
Message-ID: <122822.rc632957620@nixpkgs.nixlore.dev>
In-Reply-To: <122822.rc632945262@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.rc632945262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r632957620
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ackee.nix b/nixos/modules/services/web-apps/ackee.nix
> @@ -0,0 +1,135 @@
> [...]
> +        && versionOlder config.services.mongodb.package.version "4.0.6") [
> +      "Ackee needs at least mongodb 4.0.6"
> +    ];
> +
> +    systemd.services.ackee = {
> +      description = "Ackee Service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" "mongodb.service" ];

Then this would still wait until a local mongodb is started. If there is no local mongodb service, it will ignore it and start without waiting.
So yes, this is not optimal, but I think it’s not too bad either (matching `ACKEE_MONGODB` seems more brittle, especially as it can be provided in the `settingsFile`).
I’m happy to change that if there is a better way.
