From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sun, 10 Apr 2022 16:36:30 +0000
Message-ID: <167863.rc846804720@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846093844@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846093844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846804720
X-GitHub-Login: cheriimoya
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

so simply returning without value would be enough here?
