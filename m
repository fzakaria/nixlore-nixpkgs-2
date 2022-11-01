From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: 2.16.8 -> 2.22.2, fix debchange editor
Date: Tue, 01 Nov 2022 20:30:43 +0000
Message-ID: <198837.rc1010870812@nixpkgs.nixlore.dev>
In-Reply-To: <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
References: <198837@nixpkgs.nixlore.dev> <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198837#discussion_r1010870812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/debian-devscripts/default.nix b/pkgs/tools/misc/debian-devscripts/default.nix
> @@ -1,25 +1,35 @@
> [...]
> +, perlPackages, curl, gnupg, diffutils, nano, pkg-config, bash-completion, help2man
>  , sendmailPath ? "/run/wrappers/bin/sendmail"
>  }:
>  
>  let
>    inherit (python3Packages) python setuptools;
> +  sensible-editor = writeScript "sensible-editor" ''
> +    #!/bin/sh

```suggestion
  sensible-editor = writeShellScript "sensible-editor" ''
```
