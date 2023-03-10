From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 10 Mar 2023 01:49:02 +0000
Message-ID: <167863.rc1131859341@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846821012@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846821012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r1131859341
X-GitHub-Login: hcsch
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

I agree with @cheriimoya here. Fiddling with NetworkManager dispatcherScripts I made a mistake causing `setup-etc.pl` to fail copying the temporary symlink to its final target. The file path and line number helped me figuring out the issue (and the warning introduced in this PR will help some more in the future).
