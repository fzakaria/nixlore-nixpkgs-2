From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/image: write `systemd-repart` output to `$out/repart-output.json`
Date: Tue, 01 Aug 2023 19:34:17 +0000
Message-ID: <246603.rc1281067229@nixpkgs.nixlore.dev>
In-Reply-To: <246603.rc1281046184@nixpkgs.nixlore.dev>
References: <246603@nixpkgs.nixlore.dev> <246603.rc1281046184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246603#discussion_r1281067229
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
> @@ -90,9 +90,15 @@ in
>      import os
>      import subprocess
>      import tempfile
> +    import json
>  
>      tmp_disk_image = tempfile.NamedTemporaryFile()
>  
> +    with open("${nodes.machine.system.build.image}/output.json") as f:

Works for me, it's all gone.
