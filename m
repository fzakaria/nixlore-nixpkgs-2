From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: allow access to serial devices
Date: Tue, 24 Aug 2021 13:30:03 +0000
Message-ID: <135492.rc694851509@nixpkgs.nixlore.dev>
In-Reply-To: <135492.rc694839454@nixpkgs.nixlore.dev>
References: <135492@nixpkgs.nixlore.dev> <135492.rc694839454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135492#discussion_r694851509
X-GitHub-Login: mweinelt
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

No, because `dialout` is really the default for these kinds of devices. Not hardcoding would be a good idea, if `dialout` wasn't the common case here, but is is, so I'm somewhat against introducing more options.

In fact I'm not even sure we should provide `services.octoprint.user` and `services.octoprint.group`, because I feel they have been introduced as a workaround for access to these devices.
