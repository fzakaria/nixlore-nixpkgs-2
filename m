From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 1.0.1 -> 1.1.0
Date: Sat, 24 Apr 2021 10:43:46 +0000
Message-ID: <120507.c826073227@nixpkgs.nixlore.dev>
In-Reply-To: <120507@nixpkgs.nixlore.dev>
References: <120507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120507#issuecomment-826073227
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gebner can you check if the patch works? For some reason I can't reproduce the errors in #118362.

Works fine, but I think it only has an effect if `i2c-dev` is not loaded:
```
# without patch
Unable to read modules.builtin
Module i2c-dev is not loaded and ddcutil can't determine if it is built into the kernel
Bus /dev/i2c-8 not found

# with patch
Module i2c-dev is not loaded and not built into the kernel.
ddcutil requires module i2c-dev
```
