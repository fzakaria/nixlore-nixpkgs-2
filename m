From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 13:56:40 +0000
Message-ID: <167863.rc846138556@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846093844@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846093844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846138556
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,52 +1,64 @@
> [...]
> -            unless (isStatic("$path/$name")) {
> +            if ($name eq "." || $name eq "..") {
> +                next;
> +            }
> +            if (not (is_static("$path/$name"))) {
>                  return 0;
>              }
>          }

Or:
```perl
foreach my $name (@names) {
    return unless is_static("$path/$name");
}
```
