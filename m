From: "mkenigs" <mkenigs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 01 Oct 2021 16:34:29 +0000
Message-ID: <126713.rc720388696@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r720388696
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -242,113 +229,257 @@ def _perform_ocr_on_screenshot(
> [...]
> -        def create_dir(name: str) -> str:
> -            path = os.path.join(tmp_dir, name)
> -            os.makedirs(path, mode=0o700, exist_ok=True)
> -            return path
> +class StartCommand:
> +    """The Base Start Command knows how to append the necesary
> +    runtime qemu options as determined by a particular test driver
> +    run. Any such start command is expected to hapily receive and

```suggestion
    run. Any such start command is expected to happily receive and
```
