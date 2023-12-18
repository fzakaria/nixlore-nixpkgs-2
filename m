From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Mon, 18 Dec 2023 13:22:05 +0000
Message-ID: <258684.rc1430137730@nixpkgs.nixlore.dev>
In-Reply-To: <258684.rc1429787997@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.rc1429787997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1430137730
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -23,19 +30,44 @@ python3Packages.buildPythonPackage rec {
> [...]
> +    mkdir -p $out/share/applications
> +    mkdir $out/share/pixmaps
> +    cp scripts/auto-cpufreq-gtk.desktop $out/share/applications
> +    cp images/icon.png $out/share/pixmaps/auto-cpufreq.png
> +
> +    # polkit policy
> +    mkdir -p $out/share/polkit-1/actions
> +    cp scripts/org.auto-cpufreq.pkexec.policy $out/share/polkit-1/actions

My question was merely how to make sure that the polkit policy is correctly used.

As an example using custom `udev` rules, is [`projecteur`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/projecteur.nix), as you can see, it provides an `udev` rule and `services.udev.packages` need to be enabled.

Do we need to do something similar with `auto-cpufreq` ?
