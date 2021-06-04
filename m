From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 13:32:39 +0000
Message-ID: <125418.rc645573831@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645366771@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645366771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645573831
X-GitHub-Login: blaggacao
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

I see what you mean.

If you look back in the commit history, there was another class `StartCommand` that seemed to have been dead code already for a while.

I think it's worth to have a little discussion on that gone class (should it be gone?) and if similar classes have a right to exist.

Still classing the whole thing is necessary for properly typing the function arguments ("guarantee the contract") but, strictly speaking, it doesn't need a separate "BaseClass" any more.

For sake of conciseness, I don't want to pass the untyped "nixscript" (all by itself) down to the machine class.
