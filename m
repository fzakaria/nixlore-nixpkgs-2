From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/geoipupdater: Fix initial setup, add stricter security, fix a filename
Date: Mon, 07 Jun 2021 12:31:35 +0000
Message-ID: <126058.rc646543172@nixpkgs.nixlore.dev>
In-Reply-To: <126058.rc646508480@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev> <126058.rc646508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058#discussion_r646543172
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -139,7 +150,40 @@ in
> [...]
> +        LockPersonality = true;
> +        SystemCallArchitectures = "native";
> +        DeviceAllow = "";
> +        DevicePolicy = "closed";
> +      };
> +    };
> +
> +    systemd.timers.geoipupdate-initial-run = {

Which `requires` are you referring to? The service is only run by a timer. Adding it to `multi-user.target` makes it run on every configuration switch, which is probably too often.
