From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 03 Apr 2022 00:50:35 +0000
Message-ID: <153072.rc841135908@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r841135908
X-GitHub-Login: lucasew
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

Is this mutable state? Isnt it better to copy only if the destination does not exist?
