From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 17 Oct 2023 18:37:35 +0000
Message-ID: <256230.rc1362603470@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362603470
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
> @@ -0,0 +1,121 @@
> [...]
> +
> +    proc = subprocess.run(
> +        [
> +            CONFIG["nixExe"],
> +            "show-derivation",
> +            drv_path,
> +        ],
> +        capture_output=True,

IIRC this requires the `nix-command` experimental feature. Should I just assume the 1st argument to always be the path to the `.drv` and read it directly?
