From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: allow access to serial devices
Date: Wed, 25 Aug 2021 09:49:15 +0000
Message-ID: <135492.rc695588949@nixpkgs.nixlore.dev>
In-Reply-To: <135492.rc694839454@nixpkgs.nixlore.dev>
References: <135492@nixpkgs.nixlore.dev> <135492.rc694839454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135492#discussion_r695588949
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

My only concern was to allow users to change that dialout group, but I agree that's an advanced operation and that probably they will know how to override a module at that point.
As for the User and Group I noticed that many services are being converted to DynamicUser=true and that most of them have no persistent state so I assume it's unrelated to the device access and it concerns who can read/write the state directory more.
LGTM but I have no access to my printer, might test in nixos-shell soon
