From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Tue, 08 Dec 2020 14:28:12 +0000
Message-ID: <106336.rc538432654@nixpkgs.nixlore.dev>
In-Reply-To: <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
References: <106336@nixpkgs.nixlore.dev> <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106336#discussion_r538432654
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -418,6 +420,12 @@ sub filterUnits {
>  print STDERR "setting up tmpfiles\n";
>  system("@systemd@/bin/systemd-tmpfiles", "--create", "--remove", "--exclude-prefix=/dev") == 0 or $res = 3;
>  
> +# Services depending on DynamicUser needs nscd to resolve users/groups

Not sure I fully understand what this does, but I guess it ensures nscd is restarted before other services (is that right?) 

If so, we should extend this comment a bit further to describe this, and add a test to ensure this somewhat (maybe grep for the log output for this)
