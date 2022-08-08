From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Mon, 08 Aug 2022 19:04:01 +0000
Message-ID: <179396.rc940568781@nixpkgs.nixlore.dev>
In-Reply-To: <179396.patch.4f8178d5e39a@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev> <179396.patch.4f8178d5e39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#discussion_r940568781
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,9 +1,10 @@
> [...]
>  , fetchpatch
>  , kernel
> -, date ? "2022-04-25"
> -, commit ? "bdf6d7c1350497bc7b0be6027a51d9330645672d"
> -, diffHash ? "09bcbklvfj9i9czjdpix2iz7fvjksmavaljx8l92ay1i9fapjmhc"
> +, date ? "2022-07-25"
> +, commit ? "5549e504645ac9ae570323eab6417b560a7def9b"
> +, diffHash ? "sha256-DStuK3TSFB2BgVLMFxhL+q7RteURvYDj/RF14D5ENuw="

Package arguments should not be non-package arguments unless there is little chance packages with that name will be introduced (like `enableFoo` or `withBar`). Otherwise `callPackage` will substitute them when e.g. #172568 is merged.
