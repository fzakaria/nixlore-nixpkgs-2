From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Thu, 21 Sep 2023 11:38:29 +0000
Message-ID: <251878.rc1332917614@nixpkgs.nixlore.dev>
In-Reply-To: <251878@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#discussion_r1332917614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napalm/default.nix b/pkgs/development/python-modules/napalm/default.nix
> @@ -17,42 +46,31 @@ buildPythonPackage rec {
> [...]
>      netaddr
> -    pyyaml
> -    pyeapi
>      netmiko
> -    junos-eznc
> -    ciscoconfparse
> +    # breaks infinite recursion
> +    (netutils.override { napalm = null; })

This sparked my eye because normally we would do that in python-packages.nix but since we got the hook that catches conflicts that might be okay.
