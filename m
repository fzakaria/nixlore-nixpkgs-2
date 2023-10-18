From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Wed, 18 Oct 2023 11:04:23 +0000
Message-ID: <258684.rc1363680428@nixpkgs.nixlore.dev>
In-Reply-To: <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1363680428
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -23,11 +27,17 @@ python3Packages.buildPythonPackage rec {
> [...]
> -    ./prevent-update.patch
> -  ];
> + ];
> +
> +  postPatch = ''
> +    substituteInPlace auto_cpufreq/core.py --replace '/opt/auto-cpufreq/override.pickle' /var/run/override.pickle
> +    substituteInPlace scripts/org.auto-cpufreq.pkexec.policy --replace "/opt/auto-cpufreq/venv/bin/auto-cpufreq" $out/bin/auto-cpufreq
> +    '';

```suggestion
  postPatch = ''
    substituteInPlace auto_cpufreq/core.py --replace '/opt/auto-cpufreq/override.pickle' /var/run/override.pickle
    substituteInPlace auto_cpufreq/gui/app.py --replace '/usr/local/share/auto-cpufreq/images/icon.png' $out/share/auto-cpufreq/images/icon.png
    substituteInPlace auto_cpufreq/gui/app.py --replace '/usr/local/share/auto-cpufreq/scripts/style.css' $out/share/auto-cpufreq/scripts/style.css
    substituteInPlace scripts/org.auto-cpufreq.pkexec.policy --replace "/opt/auto-cpufreq/venv/bin/auto-cpufreq" $out/bin/auto-cpufreq
    '';
```
