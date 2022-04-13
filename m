From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 13 Apr 2022 06:58:38 +0000
Message-ID: <153072.rc849142266@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc841135908@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc841135908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r849142266
X-GitHub-Login: rytec-nl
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

I added a check for `usb.db`, the other files should to be updated after a nomachine update, so instead of adding logic to do that I think simply overwriting them is easier.
