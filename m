From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Wed, 10 May 2023 13:10:13 +0000
Message-ID: <215158.rc1189889149@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1187783534@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1187783534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1189889149
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15867,6 +15867,8 @@ with pkgs;
>  
>    ograc = callPackage ../development/tools/rust/ograc { };
>  
> +  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };

I see what you mean: I'm a little confused about this, because I usually use flakes which gives an error if you try and build the whole attrset. It also gives tab completion off of `opensmalltalk-vm` which is nice.
```
$ nix build ~/nixpkgs#opensmalltalk-vm
error: flake output attribute 'legacyPackages.aarch64-linux.opensmalltalk-vm' is not a derivation

$ nix build ~/nixpkgs#opensmalltalk-vm.<TAB>
~/nixpkgs#opensmalltalk-vm.override
~/nixpkgs#opensmalltalk-vm.overrideDerivation
~/nixpkgs#opensmalltalk-vm.squeak-cog-spur
~/nixpkgs#opensmalltalk-vm.squeak-stack-spur
```
Do you happen to know how `nix build -f` chooses which element of the attrset to build? Also, I think this should be less of an issue now that the newspeak VM has a binary called `newspeak` and not `squeak`.
