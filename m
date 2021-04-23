From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use a variety of different Tesseract settings for OCR
Date: Fri, 23 Apr 2021 15:29:10 +0000
Message-ID: <120349.c825737287@nixpkgs.nixlore.dev>
In-Reply-To: <120349@nixpkgs.nixlore.dev>
References: <120349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120349#issuecomment-825737287
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you want to achieve makes sense. Are you open to a little sw-engineering/design refactoring consideration?

Looking at this code and have it grow more complex, i think the whole screenshot/OCR stuff might look differently.

- we have two nearly identical code paths that take screenshots (only real difference is output type)
- while taking a screenshot is something very machine specific, transforming a screenshot into a list of strings has nothing to do with VMs, so it could be a static function of Machine or even better a free function.

What do you think about:

- creating a function roughly like `get_screenshot_text(image_path, oem_model_id=0) -> List[str]`
- `get_screen_text_variants` becomes a rough two-liner concatenation of `screenshot` and a list mapping over `get_screenshot_text`

Then we might be able to delete some duped code and have domain knowledge separated a bit more.
