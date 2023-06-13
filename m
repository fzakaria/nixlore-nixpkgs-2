From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php80: mark as broken on 23.11
Date: Tue, 13 Jun 2023 08:45:30 +0000
Message-ID: <236904.rc1227763443@nixpkgs.nixlore.dev>
In-Reply-To: <236904.rc1225868468@nixpkgs.nixlore.dev>
References: <236904@nixpkgs.nixlore.dev> <236904.rc1225868468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236904#discussion_r1227763443
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -337,6 +337,7 @@ let
>              maintainers = teams.php.members;
>              platforms = platforms.all;
>              outputsToInstall = [ "out" "dev" ];
> +            broken = (versionOlder version "8.1") && (isInOldestRelease 2305); # Will automatically break php < 8.0 with 23.11

> The fact we were not able to remove PHP 8.0 entirely for 23.05 is already less than ideal: PHP 8.0 security supports ends a bit before the sunset of 23.05.

Agreed.

> I'm still not sure to understand what's the point of marking PHP 8.0 as broken right now?

Again, it won't mark it as broken just yet. It will be marked broken once the next release maintainer bumps the version before branch-off which, in this case, should be right around the time it goes EOL anyways.

> It is likely to confuse users as they will end up compiling the package instead of pulling it from the binary cache and there is no easy way to understand why.

Agreed. Though until we have [a better way to do this](https://github.com/NixOS/rfcs/pull/127), this is how it's done unfortunately.

Another way to do it would be to keep it unbroken but start adding CVEs as they come in; marking the package as insecure. I don't really like this option because it'd communicate to the user that php80 is still supported and the expectation of supported software on a stable release is to stay supported, which it won't. Also maintenance burden.

An alternative that I have thought of/discovered just now would be to treat it like openssl_1_1; add a pseudo vulnerability: https://github.com/NixOS/nixpkgs/blob/c66b67fde8b00849790cd5d5fb68d2a1cc2d860e/pkgs/development/libraries/openssl/default.nix#L236-L238

Since there's precedent for this in Nixpkgs, would you be fine with that?

> PHP 8.1 was released 1.5 year ago, if upstream cannot keep up with PHP releases resources are probably best spent on working to help them with the compat issues instead

This is the best solution. I wish it was an option. Nobody should use or support EOL software.

[Grocy upstream is not very cooperative and does not see any issue.](https://github.com/grocy/grocy/issues/2251)

They've got 8.1 support in their dev branch but I wouldn't be comfortable shipping it. I have no idea about PHP, so I couldn't do a backport either.

> For Limesurvey since [bc48fa8](https://github.com/NixOS/nixpkgs/commit/bc48fa8f5e3c09b1c401b21388f2f429df1ad536) the 6.x version was released and it supports PHP 8.1.

Great!
