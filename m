From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-cpufreq: 1.5.3 -> 1.6.1
Date: Wed, 10 Feb 2021 14:31:45 +0000
Message-ID: <112600.rc573773185@nixpkgs.nixlore.dev>
In-Reply-To: <112600.patch.5a021b9ce6db@nixpkgs.nixlore.dev>
References: <112600@nixpkgs.nixlore.dev> <112600.patch.5a021b9ce6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112600#discussion_r573773185
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -2,23 +2,20 @@
> [...]
>  
>    propagatedBuildInputs = with python3Packages; [ click distro psutil ];
>  
>    doCheck = false;
>    pythonImportsCheck = [ "auto_cpufreq" ];
>  
> -  # patch to prevent script copying and to disable install
> -  patches = [ ./prevent-install-and-copy.patch ];

This patch is required, because auto-cpufreq errors with:
`FileNotFoundError: [Errno 2] No such file or directory: '/usr/local/share/auto-cpufreq/scripts/cpufreqctl.sh'`
[updated patch](https://gist.github.com/Technical27/7686be7f131964f58136671cb4bd59f2)
