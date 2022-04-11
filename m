From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Mon, 11 Apr 2022 07:56:15 +0000
Message-ID: <153072.rc847044113@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc841135908@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc841135908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r847044113
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,233 @@
> [...]
> +        ExecStartPre = let
> +          preStartScript = ''
> +            set -euo pipefail
> +
> +            # always update to current version of files
> +            cp ${nxserver}/NX/etc.static/version /etc/NX/
> +            cp ${nxserver}/NX/etc.static/update.cfg /etc/NX/
> +            cp ${nxserver}/NX/etc.static/usb.db /etc/NX/

Yeah, I think it's only the files from `nxclient` (`version` and `update.cfg`) that should be overwritten every time.
