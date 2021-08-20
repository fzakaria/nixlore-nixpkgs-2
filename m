From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 20 Aug 2021 14:34:49 +0000
Message-ID: <126713.rc692996409@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r692996409
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -245,110 +229,252 @@ def _perform_ocr_on_screenshot(
> [...]
> +        shared_dir: pathlib.Path,
> +    ) -> os._Environ:
> +        env = os.environ
> +        env.update(
> +            {
> +                "TMPDIR": str(state_dir),
> +                "SHARED_DIR": str(shared_dir),
> +                "USE_TMPDIR": "1",

@tfc I couldn't really make sense of the neccessity of this env variable. We might take a critical look at it.
