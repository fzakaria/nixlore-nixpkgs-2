From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sun, 17 Apr 2022 11:32:32 +0000
Message-ID: <167863.rc851742727@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846821012@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846821012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r851742727
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,82 +1,85 @@
> [...]
> +use File::Copy qw(copy);
> +use File::Find qw(find);
> +use File::Path qw(make_path rmtree);
> +use File::Slurp qw(read_file write_file);
> +use File::Spec::Functions qw(catfile);
>  
> -my $etc = $ARGV[0] or die;
> +my $etc = $ARGV[0] or die("This script must be called with an argument which expresses the new /etc directory in the nix store");

is this needed? personally i like to see exactly where something fails
