From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sat, 09 Apr 2022 14:04:56 +0000
Message-ID: <167863.rc846635181@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846107522@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846107522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846635181
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -55,28 +61,31 @@ sub isStatic {
>  # in the current one.  For efficiency, don't look under /etc/nixos
>  # (where all the NixOS sources live).
>  sub cleanup {
> -    if ($File::Find::name eq "/etc/nixos") {
> +    my $filename = $_;

Suggestion incorrect
