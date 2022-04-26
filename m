From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: prune old versions; restructure
Date: Tue, 26 Apr 2022 09:09:10 +0000
Message-ID: <166447.rc858475376@nixpkgs.nixlore.dev>
In-Reply-To: <166447.rc858097858@nixpkgs.nixlore.dev>
References: <166447@nixpkgs.nixlore.dev> <166447.rc858097858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166447#discussion_r858475376
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14660,12 +14660,8 @@ with pkgs;
> [...]
> -  inherit (callPackage ../tools/admin/ansible { })
> -    ansible
> -    ansible_2_8
> -    ansible_2_9
> -    ansible_2_10
> -    ansible_2_11;
> +  ansible = ansible_2_12;
> +  ansible_2_12 = python3Packages.toPythonApplication python3Packages.ansible-core;

Tracking multiple ansible versions is not unusual, so I will keep this as is.

With 2.11 I decided to drop it, because we can't support it throughout the 22.05 release.
