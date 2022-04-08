From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 13:42:09 +0000
Message-ID: <167863.rc846124656@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846124656
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -85,62 +94,78 @@ sub cleanup {
> [...]
> +write_file("/etc/.clean", { atomic => 1 }, map { "$_\n" } @copied) or die("Failed writing to /etc/.clean");
> 
>  # Create /etc/NIXOS tag if not exists.
>  # When /etc is not on a persistent filesystem, it will be wiped after reboot,
>  # so we need to check and re-create it during activation.
> -open TAG, ">>/etc/NIXOS";
> -close TAG;
> +open(my $TAG, ">>", "/etc/NIXOS") or die("Couldn't create /etc/NIXOS");

```suggestion
open(my $TAG, ">>", "/etc/NIXOS") or die("Couldn't create /etc/NIXOS: $!");
```
