From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Fri, 20 Jan 2023 15:01:03 +0000
Message-ID: <210666.rc1082668854@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1082668854
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +    != {};
> +
> +  autosuspend-conf =
> +    settingsFormat.generate "autosuspend.conf" ({general = cfg.settings;} // checks // wakeups);
> +
> +  autosuspend = cfg.package;
> +
> +  version = "4.3.0";

using a fixed version to generate links isn't that great if it's an actual version number. could we use `stable` instead (which also points to 4.3 right now)?
