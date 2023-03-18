From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sat, 18 Mar 2023 00:37:41 +0000
Message-ID: <167863.rc1140857505@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc1131903385@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc1131903385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r1140857505
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,82 +1,111 @@
> [...]
> +## no critic(RegularExpressions::RequireExtendedFormatting)
> +## no critic(RegularExpressions::RequireDotMatchAnything)
> +
> +my $etc = $ARGV[0];
> +if ($etc eq "") {
> +    die("This script must be called with an argument which expresses the new /etc directory in the nix store");
> +}
>  my $static = "/etc/static";

I'm hardly a perl expert either, but I always appreciate being able to see at a glance which name refers to a constant and which to a variable. Thanks for adopting the change :)
