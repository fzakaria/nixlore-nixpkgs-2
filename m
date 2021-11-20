From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use pathlib.Path over os.path
Date: Sat, 20 Nov 2021 13:09:21 +0000
Message-ID: <146716.rc753673738@nixpkgs.nixlore.dev>
In-Reply-To: <146716.patch.9cecb4df48e5@nixpkgs.nixlore.dev>
References: <146716@nixpkgs.nixlore.dev> <146716.patch.9cecb4df48e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146716#discussion_r753673738
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -198,7 +198,7 @@ def retry(fn: Callable, timeout: int = 900) -> None:
>  
>  
>  def _perform_ocr_on_screenshot(
> -    screenshot_path: str, model_ids: Iterable[int]
> +    screenshot_path: Union[str, Path], model_ids: Iterable[int]

can this simply be a `Path` without the string option?
