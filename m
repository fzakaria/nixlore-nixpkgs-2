From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-cpufreq: 1.7.1 -> 1.9.6
Date: Thu, 18 Aug 2022 10:48:56 +0000
Message-ID: <187047.rc948980779@nixpkgs.nixlore.dev>
In-Reply-To: <187047.rc948882182@nixpkgs.nixlore.dev>
References: <187047@nixpkgs.nixlore.dev> <187047.rc948882182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187047#discussion_r948980779
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -25,15 +30,18 @@ python3Packages.buildPythonPackage rec {
>  
>      # patch to prevent script copying and to disable install
>      ./prevent-install-and-copy.patch
> +
> +    # patch to remove venvs from the service file
> +    ./remove-service-venv.patch

There are issues complaining about `venv` stuff, but they're mostly resolved by users switching to the Snap package.

Basically this is just an artifact of how auto-cpufreq is typically installed that prevents us from trivially upgrading from version 1.7.1.  As far as I can tell - it's not necessary _except_ to reduce the dependency on the system python version.
