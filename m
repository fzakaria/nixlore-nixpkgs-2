From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sun, 10 Apr 2022 17:58:08 +0000
Message-ID: <167863.rc846821012@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846821012
X-GitHub-Login: stigtsp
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

```suggestion
my $etc = $ARGV[0] or die("This script must be called with an argument which expresses the new /etc directory in the nix store\n");
```

Ending the `die()` with a newline avoids printing ilne numbers etc.
