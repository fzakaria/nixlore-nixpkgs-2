From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.8.10 -> 1.8.12
Date: Thu, 02 Mar 2023 11:00:09 +0000
Message-ID: <218459.rc1122921440@nixpkgs.nixlore.dev>
In-Reply-To: <218459.rc1121650633@nixpkgs.nixlore.dev>
References: <218459@nixpkgs.nixlore.dev> <218459.rc1121650633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218459#discussion_r1122921440
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -79,10 +80,11 @@ let
> [...]
> -  runPythonCommand = name: buildCommandPython: runCommand name {
> -    nativeBuildInputs = [ python3 ];
> +  runPythonCommand = name: buildCommandPython: runCommand name
> +    {
> +      nativeBuildInputs = [ python3 ];
>        inherit buildCommandPython;
> -  } ''
> +    } ''

Right, that seems to be a big in nixpkgs-fmt. I put the string on a single line to work around that for now.
