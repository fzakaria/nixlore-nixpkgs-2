From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use a variety of different Tesseract settings for OCR
Date: Fri, 23 Apr 2021 18:39:48 +0000
Message-ID: <120349.c825848178@nixpkgs.nixlore.dev>
In-Reply-To: <120349@nixpkgs.nixlore.dev>
References: <120349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120349#issuecomment-825848178
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of ImageMagick used by the tests (intentionally) has no PNG support.

I think actually rearchitecting this code to put `self.send_monitor_command("screendump {}".format(tmp))` into its own method is possibly a bit overkill: we need the PPM version of the screenshot for the purposes of doing OCR, and it makes the code more complex to read without adding any obvious value if we refactor that out.

If we were taking screenshots in 4 or 5 places then it would probably be more worthwhile, but in this case I'm going to argue that the code is more readable this way than having a more deeply-nested call tree.
