From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: allow access to serial devices
Date: Tue, 24 Aug 2021 13:16:23 +0000
Message-ID: <135492.rc694839454@nixpkgs.nixlore.dev>
In-Reply-To: <135492.patch.f8df7606683f@nixpkgs.nixlore.dev>
References: <135492@nixpkgs.nixlore.dev> <135492.patch.f8df7606683f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135492#discussion_r694839454
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
> @@ -122,6 +122,9 @@ in
>          ExecStart = "${pluginsEnv}/bin/octoprint serve -b ${cfg.stateDir}";
>          User = cfg.user;
>          Group = cfg.group;
> +        SupplementaryGroups = [
> +          "dialout"

Did you consider adding an option like the one gammu has that defaults to "dialout" to avoid hardcoding? e.g. `services.octoprint.deviceGroup`
