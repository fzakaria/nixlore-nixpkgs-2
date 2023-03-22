From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psutil: Skip another test with a build impurity
Date: Wed, 22 Mar 2023 12:54:30 +0000
Message-ID: <222246.rc1144765076@nixpkgs.nixlore.dev>
In-Reply-To: <222246.patch.31bc4ea68864@nixpkgs.nixlore.dev>
References: <222246@nixpkgs.nixlore.dev> <222246.patch.31bc4ea68864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222246#discussion_r1144765076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
> @@ -42,15 +42,16 @@ buildPythonPackage rec {
> [...]
>    disabledTests = [
>      "cpu_freq"
>      "cpu_times"
>      "disk_io_counters"
>      "sensors_battery"
> +    "sensors_temperatures"
>      "user"
>      "test_disk_partitions" # problematic on Hydra's Linux builders, apparently

We should add a comment that those tests are disabled because they are impure
