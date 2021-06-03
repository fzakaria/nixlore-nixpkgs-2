From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 06:16:06 +0000
Message-ID: <125418.rc644513311@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r644513311
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
> @@ -0,0 +1,794 @@
> [...]
> +            raise Exception(f"OCR failed with exit code {ret.returncode}")
> +        model_results.append(ret.stdout.decode("utf-8"))
> +
> +    return model_results
> +
> +
> +class Machine:
> +    def __init__(self, args: Dict[str, Any]) -> None:

Could we define args with default values instead of using a `Dict`.
