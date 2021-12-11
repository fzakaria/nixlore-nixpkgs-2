From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Add a massive test and do a slight refactor
Date: Sat, 11 Dec 2021 14:50:26 +0000
Message-ID: <149837.rc767161543@nixpkgs.nixlore.dev>
In-Reply-To: <149837.patch.68076287918c@nixpkgs.nixlore.dev>
References: <149837@nixpkgs.nixlore.dev> <149837.patch.68076287918c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149837#discussion_r767161543
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -170,7 +170,9 @@ sub handleModifiedUnit {
>          elsif (!boolIsTrue($unitInfo->{'X-RestartIfChanged'} // "yes") || boolIsTrue($unitInfo->{'RefuseManualStop'} // "no") || boolIsTrue($unitInfo->{'X-OnlyManualStart'} // "no")) {
>              $unitsToSkip->{$unit} = 1;
>          } else {
> -            if (!boolIsTrue($unitInfo->{'X-StopIfChanged'} // "yes")) {
> +            # It doesn't make sense to stop and start non-services because
> +            # they can't have ExecStop=
> +            if (!boolIsTrue($unitInfo->{'X-StopIfChanged'} // "yes") || $unit !~ /\.service$/) {

Note: LGTM, on my system this should affect a few targets and timers.
However, the `if ($unit =~ /\.service$/)` in the else branch below will always be true now.
This could be changed in a later PR though as it looks like this whole subroutine could be refactored a bit (e.g. converting this `if` into an `elsif`).
