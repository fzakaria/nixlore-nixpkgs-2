From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 10:58:06 +0000
Message-ID: <137124.rc705219067@nixpkgs.nixlore.dev>
In-Reply-To: <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev> <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#discussion_r705219067
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -395,6 +412,15 @@ sub filterUnits {
> [...]
> +# Handle the activation script requesting the restart or reload of a unit.
> +# We can only restart and reload (not stop/start) because the units to be
> +# stopped are already stopped before the activation script is run.
> +$unitsToRestart{$_} = 1 foreach
> +    split('\n', read_file($restartByActivationFile, err_mode => 'quiet') // "");
> +
> +$unitsToReload{$_} = 1 foreach
> +    split '\n', read_file($reloadByActivationFile, err_mode => 'quiet') // "";

ditto
```suggestion
    split('\n', read_file($reloadByActivationFile, err_mode => 'quiet') // "");
```
