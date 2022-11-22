From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 22 Nov 2022 15:01:50 +0000
Message-ID: <201562.rc1029442842@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1029435112@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1029435112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1029442842
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/flags.nix b/nixos/modules/services/monitoring/osquery/flags.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +with builtins;
> +with lib;
> +rec {
> +  # conf is the osquery configuration file used when the --config_plugin=filesystem.
> +  # filesystem is the osquery default value for the config_plugin flag.
> +  conf =
> +    if usingFilesystemConfigPlugin then

Another option: you could set `--config_plugin=filesystem` and `--config_path=${the derivation from the config file}` in the main `cfg.flags` unconditionally, *without* `lib.mkDefault`. This will require users to use `lib.mkForce` to override. That makes sense to me—any other plugins are definitely not the "happy path."
