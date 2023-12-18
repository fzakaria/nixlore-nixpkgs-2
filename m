From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Mon, 18 Dec 2023 09:48:06 +0000
Message-ID: <258684.rc1429815024@nixpkgs.nixlore.dev>
In-Reply-To: <258684.rc1429787997@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.rc1429787997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1429815024
X-GitHub-Login: futile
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

Well, auto-cpufreq usually runs as a daemon/background process, so just installing the package should only provide the binaries etc. I like that it's a service.

Also, the autocpufreq-service clashes with gnome3's power management (even with the service, sadly), so automatically running the service after installing the package would maybe also not be super nice.
