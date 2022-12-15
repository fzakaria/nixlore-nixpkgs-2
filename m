From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 00:30:47 +0000
Message-ID: <192285.rc1049100387@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049100387
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +        type = types.nonEmptyStr;
> +        default = "akkoma";
> +        description = mdDoc "Group account under which Akkoma runs.";
> +      };
> +
> +      stateDir = mkOption {
> +        type = absolutePath;
> +        default = "/var/lib/akkoma";

So, this points by default at the StateDirectory. We use the same mechanism (system'd StateDirectory) to precreate its two subdirs.

1. What creates the subdirs when the state directory is different? Does this mean we need to mention only `akkoma` itself in `StateDirectory` and rely on that mechanism to create the two subdirs?
2. Does akkoma work (esp. given all the sandboxing options that you set) with a different state directory at all?

Consider (instead of sometimes using `StateDirectory` and sometimes not) either:
1. Always using systemd-provided `StateDirectory` and not providing an option to use a different state directory.
2. Always using a self-provided state directory and not using StateDirectory (`systemd.tmpfiles` would be helpful when setting it up if you decide to go this way). (NB: Note that `/var/lib` is not reserved by systemd in any way and you can use this approach with the same default path.)

Either of these approaches would eliminate one significant variance in configuration.
