From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Be more careful with -idirafter and libSystem on darwin platform
Date: Fri, 09 Sep 2022 16:37:15 +0000
Message-ID: <190005.c1242204765@nixpkgs.nixlore.dev>
In-Reply-To: <190005@nixpkgs.nixlore.dev>
References: <190005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190005#issuecomment-1242204765
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so libc include path is written to `nix-support/libc-cflags` file here: https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/build-support/cc-wrapper/default.nix#L354

And then read to the `NIX_CFLAGS_COMPILE_@suffixSalt@` environment variable in actual wrapper script here: https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/build-support/cc-wrapper/add-flags.sh#L51. And passed as argument here:
https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L135
https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L198-L201.

I've tried to move this argument before user-defined `-idirafter` and now everything works fine, will prepare PR.
