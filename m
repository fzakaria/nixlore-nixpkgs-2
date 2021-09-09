From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 10:57:47 +0000
Message-ID: <137124.rc705218881@nixpkgs.nixlore.dev>
In-Reply-To: <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev> <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#discussion_r705218881
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -366,13 +375,21 @@ sub filterUnits {
>      print STDERR "would activate the configuration...\n";
>      system("$out/dry-activate", "$out");
>  
> +    $unitsToRestart{$_} = 1 foreach
> +        split('\n', read_file($dryRestartByActivationFile, err_mode => 'quiet') // "");
> +
> +    $unitsToReload{$_} = 1 foreach
> +        split '\n', read_file($dryReloadByActivationFile, err_mode => 'quiet') // "";

```suggestion
        split('\n', read_file($dryReloadByActivationFile, err_mode => 'quiet') // "");
```

Just to keep it consistent
