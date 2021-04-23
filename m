From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use a variety of different Tesseract settings for OCR
Date: Fri, 23 Apr 2021 15:52:33 +0000
Message-ID: <120349.c825751870@nixpkgs.nixlore.dev>
In-Reply-To: <120349@nixpkgs.nixlore.dev>
References: <120349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120349#issuecomment-825751870
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you want to achieve makes sense. Are you open to a little sw-engineering/design refactoring consideration?
> 
> Looking at this code and have it grow more complex, i think the whole screenshot/OCR stuff might look differently.
> 
> * we have two nearly identical code paths that take screenshots (only real difference is output type)
> * while taking a screenshot is something very machine specific, transforming a screenshot into a list of strings has nothing to do with VMs, so it could be a static function of Machine or even better a free function.
> 
> What do you think about:
> 
> * creating a function roughly like `get_screenshot_text(image_path, oem_model_id=0) -> List[str]`
> * `get_screen_text_variants` becomes a rough two-liner concatenation of `screenshot` and a list mapping over `get_screenshot_text`
> 
> Then we might be able to delete some duped code and have domain knowledge separated a bit more.

I think that's interesting. Part of the tension here is that I'm trying to not land too large a refactoring because I also want to cherrypick this into release-20.09 (which is currently broken because the Chromium test can't find some text) - to do that without possibly breaking downstream users requires that I don't remove the existing function that exists for grabbing the text off the screen, I think.

One of the other things is that the ImageMagick command for applying filters and normalizing the screenshot for use with Tesseract is *slow*, so we really only want to do that once for getting all the variants - so as a slight amendment, I think _get_screenshot_text would take a list of model IDs, so it can normalise the image and then run tesseract multiple times.

Then both `get_screen_text` and `get_screen_text_variants` can call screenshot() on self, and run the appropriate version of `_get_screenshot_text`?
