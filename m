From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/switch-to-configuration: Add small improvements
Date: Sat, 11 Dec 2021 14:07:09 +0000
Message-ID: <148751.rc767157756@nixpkgs.nixlore.dev>
In-Reply-To: <148751.patch.6f1e0dc34f72@nixpkgs.nixlore.dev>
References: <148751@nixpkgs.nixlore.dev> <148751.patch.6f1e0dc34f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148751#discussion_r767157756
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -25,7 +24,7 @@
>  my $dryRestartByActivationFile = "/run/nixos/dry-activation-restart-list";
>  my $dryReloadByActivationFile = "/run/nixos/dry-activation-reload-list";
>  
> -make_path("/run/nixos", { mode => 0755 });
> +make_path("/run/nixos", { mode => oct(755) });

https://perldoc.perl.org/File::Path - For some reason the official documentation also doesn't use the oct-function but it should be fine though. I assume the Perl function behaves like `chmod` regarding the missing `0` ("Omitted digits are assumed to be leading zeros.").
