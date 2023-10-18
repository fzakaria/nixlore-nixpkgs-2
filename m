From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Wed, 18 Oct 2023 11:04:48 +0000
Message-ID: <258684.rc1363680837@nixpkgs.nixlore.dev>
In-Reply-To: <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1363680837
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -36,6 +46,16 @@ python3Packages.buildPythonPackage rec {
>      # systemd service
>      mkdir -p $out/lib/systemd/system
>      cp ${src}/scripts/auto-cpufreq.service $out/lib/systemd/system
> +
> +    # desktop icon
> +    mkdir -p $out/share/applications
> +    mkdir $out/share/pixmaps

```suggestion
    # copy style and icon
    mkdir -p $out/share/auto-cpufreq/{images,scripts}/
    cp ${src}/images/icon.png $out/share/auto-cpufreq/images/
    cp ${src}/scripts/style.css $out/share/auto-cpufreq/scripts/

    # desktop icon
    mkdir -p $out/share/applications
    mkdir $out/share/pixmaps
```
