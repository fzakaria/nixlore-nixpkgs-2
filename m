From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 07:52:02 +0000
Message-ID: <125418.rc645366771@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645366771
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
> @@ -0,0 +1,868 @@
> [...]
> +        if ret.returncode != 0:
> +            raise Exception(f"OCR failed with exit code {ret.returncode}")
> +        model_results.append(ret.stdout.decode("utf-8"))
> +
> +    return model_results
> +
> +
> +class BaseStartCommand:

unfortunately, this is another class where i fail to understand why it exists. why don't we simply have a `assemble_qemu_commands` function that returns the whole command line?

a class that contains no state and is only used once for generating some data is just a function in disguise with some `class` and `__init__` line noise.
