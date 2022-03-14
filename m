From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Mon, 14 Mar 2022 13:28:44 +0000
Message-ID: <164034.rc825947502@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r825947502
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -873,7 +881,9 @@ sub filter_units {
> 
>      if ($state->{substate} eq "auto-restart") {
>          # A unit in auto-restart substate is a failure *if* it previously failed to start
> -        my $main_status = `$new_systemd/bin/systemctl show --value --property=ExecMainStatus '$unit'`;
> +        open(my $main_status_fd, "-|", "$new_systemd/bin/systemctl", "show", "--value", "--property=ExecMainStatus", $unit) || die("Unable to call 'systemctl show'");
> +        my $main_status = do { local $/ = undef; <$main_status_fd> };
> +        close($main_status_fd) || die("Unable to close 'systemctl show' fd");

Why not just `my $main_status = system("$new_systemd/bin/systemctl", "show", ...);` ?
