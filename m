From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sun, 10 Apr 2022 17:01:01 +0000
Message-ID: <167863.rc846814197@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846114945@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846114945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846814197
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -85,62 +94,78 @@ sub cleanup {
> [...]
> -            chmod oct($mode), "$target.tmp" or warn;
> -            rename "$target.tmp", $target or warn;
> +            chomp(my $uid = read_file("$path_to_file.uid"));
> +            chomp(my $gid = read_file("$path_to_file.gid"));
> +            copy("$static/$fn", "$target.tmp") or warn;
> +
> +            # uid could either be an uid or an username, this gets the uid
> +            if ($uid !~ /^\+/msx) {

I'd say yes, we're checking if a string starts with `+`. The other options are just adding to the clutter in my opinion.
