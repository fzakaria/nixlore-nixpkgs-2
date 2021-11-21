From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use pathlib.Path over os.path
Date: Sun, 21 Nov 2021 12:54:10 +0000
Message-ID: <146716.rc753795953@nixpkgs.nixlore.dev>
In-Reply-To: <146716.rc753673738@nixpkgs.nixlore.dev>
References: <146716@nixpkgs.nixlore.dev> <146716.rc753673738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146716#discussion_r753795953
X-GitHub-Login: Synthetica9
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

I didn't want to break the original interface in case someone depended on that, but... Maybe?
