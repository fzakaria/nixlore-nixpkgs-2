From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.8.10 -> 1.8.12
Date: Wed, 01 Mar 2023 12:34:01 +0000
Message-ID: <218459.rc1121650633@nixpkgs.nixlore.dev>
In-Reply-To: <218459.patch.74be655fa96a@nixpkgs.nixlore.dev>
References: <218459@nixpkgs.nixlore.dev> <218459.patch.74be655fa96a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218459#discussion_r1121650633
X-GitHub-Login: jtojnar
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

This does not look right. The line containing the opening string quote starts at a different column than the closing one.
