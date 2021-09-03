From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration: move all code to main function
Date: Fri, 03 Sep 2021 07:29:44 +0000
Message-ID: <136478.rc701656016@nixpkgs.nixlore.dev>
In-Reply-To: <136478.patch.67fe00e5ec52@nixpkgs.nixlore.dev>
References: <136478@nixpkgs.nixlore.dev> <136478.patch.67fe00e5ec52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136478#discussion_r701656016
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -136,358 +107,395 @@ sub fingerprintUnit {
>      return abs_path($s) . (-f "${s}.d/overrides.conf" ? " " . abs_path "${s}.d/overrides.conf" : "");
>  }
>  
> -# Figure out what units need to be stopped, started, restarted or reloaded.
> -my (%unitsToStop, %unitsToSkip, %unitsToStart, %unitsToRestart, %unitsToReload);
> +sub main {
> +    my $action = shift @ARGV;

To avoid using the global variable `@ARGV` inside main

```suggestion
    my $action = shift;
```
