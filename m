From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-cpufreq: init at 1.5.1
Date: Wed, 30 Dec 2020 13:43:10 +0000
Message-ID: <106985.rc550199214@nixpkgs.nixlore.dev>
In-Reply-To: <106985.rc550177681@nixpkgs.nixlore.dev>
References: <106985@nixpkgs.nixlore.dev> <106985.rc550177681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106985#discussion_r550199214
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/autocpu-freq/default.nix b/pkgs/tools/system/autocpu-freq/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [ click distro psutil ];
> +
> +  # patch to prevent script copying and to disable install
> +  patches = [ ./prevent-install-and-copy.patch ];
> +
> +  postInstall = ''
> +    # copy script manually
> +    cp ${src}/scripts/cpufreqctl.sh $out/bin/cpufreqctl

It seems that this script was copied from [this repo](https://github.com/konkor/cpufreq). Those files don't even exist in anywhere in auto-cpufreq, but they do exist in the other project.
