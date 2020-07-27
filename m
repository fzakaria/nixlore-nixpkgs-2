From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Mon, 27 Jul 2020 18:32:58 +0000
Message-ID: <94022.rc461088551@nixpkgs.nixlore.dev>
In-Reply-To: <94022.patch.35a0c0a803d4@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev> <94022.patch.35a0c0a803d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#discussion_r461088551
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -216,7 +216,7 @@ def __init__(self, args: Dict[str, Any]) -> None:
>              if cmd:
>                  match = re.search("run-(.+)-vm$", cmd)
>                  if match:
> -                    self.name = match.group(1)
> +                    self.name = match.group(1).replace(".", "_")

This file is named after the hostname, but later on this Python code uses the `machine.name` value as a Python variable name.
