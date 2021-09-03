From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Fri, 03 Sep 2021 16:19:06 +0000
Message-ID: <136605.rc702021520@nixpkgs.nixlore.dev>
In-Reply-To: <136605.patch.a851b4d20ee0@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev> <136605.patch.a851b4d20ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#discussion_r702021520
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -3,22 +3,25 @@
> [...]
>  # Keep track of deleted uids and gids.
>  my $uidMapFile = "/var/lib/nixos/uid-map";
>  my $uidMap = -e $uidMapFile ? decode_json(read_file($uidMapFile)) : {};
>  
>  my $gidMapFile = "/var/lib/nixos/gid-map";
>  my $gidMap = -e $gidMapFile ? decode_json(read_file($gidMapFile)) : {};
>  
> +my $is_dry = $ENV{'NIXOS_ACTION'} // "" eq "dry-activate";

To support `./update-users-groups.pl foo.json --dry-activate`

```suggestion
use Getopt::Long;

my $is_dry = $ENV{'NIXOS_ACTION'} // "" eq "dry-activate";
GetOptions("dry-activate" => \$is_dry);
```
