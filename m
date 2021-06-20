From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Sun, 20 Jun 2021 17:43:20 +0000
Message-ID: <126777.rc654967183@nixpkgs.nixlore.dev>
In-Reply-To: <126777.rc652794140@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev> <126777.rc652794140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#discussion_r654967183
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -59,5 +59,19 @@ in
> [...]
> +      else mkDefault 8192; # instead of 128
> +
> +    # Dynamic since kernel v5.11
> +    # https://github.com/torvalds/linux/commit/92890123749bafc317bbfacbe0a62ce08d78efb7
> +    boot.kernel.sysctl."fs.inotify.max_user_watches" =
> +      mkIf
> +        (config.boot.kernelPackages.kernel.kernelAtLeast "5.11")
> +        (mkDefault 1048576); # instead of 8192

Seems to be doing what you want:
```
nix-repl> linuxPackages_5_12.kernelOlder "5.11"
false

nix-repl> linuxPackages_5_10.kernelOlder "5.11" 
true
```
`kernelOlder` means “Is this kernel's version older than the provided one?” and is equivalent to:
```nix
lib.versionOlder kernel.version versionToCompareTo
```
---

> If kernelAtLeast 5.11 is [5.11 - <infinity>, then the negation of that is everything else. That everything else is where we want to apply the defaults.

`kernelOlder` is precisely the negation of `kernelAtLeast` (see <https://github.com/NixOS/nixpkgs/pull/126777#discussion_r654837656>), so exactly what you want: The “older” means version lower than, so it doesn *not* include the provide version:
```
nix-repl> let kernelPackageVersion = "5.11"; in lib.versionOlder kernelPackageVersion "5.11"
false
```
