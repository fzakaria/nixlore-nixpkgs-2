From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/image: write `systemd-repart` output to `$out/repart-output.json`
Date: Tue, 01 Aug 2023 19:10:32 +0000
Message-ID: <246603.rc1281046184@nixpkgs.nixlore.dev>
In-Reply-To: <246603.r1557571508@nixpkgs.nixlore.dev>
References: <246603@nixpkgs.nixlore.dev> <246603.r1557571508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246603#discussion_r1281046184
X-GitHub-Login: nikstur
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

I don't think this is a super useful tests because it tests internals of the output representation. Overall, I don't think we need a test for the output at all.
