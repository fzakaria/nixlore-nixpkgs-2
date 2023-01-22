From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Sun, 22 Jan 2023 11:06:30 +0000
Message-ID: <210666.rc1083432128@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1082668854@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1082668854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1083432128
X-GitHub-Login: xlambein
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

Yeah ideally I'd want it to pick the version number in the `autosuspend` package itself, but NixOS doesn't like that.  I'm fine with using `stable`, it's probably a better default than a specific version number.
