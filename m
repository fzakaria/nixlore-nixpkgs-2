From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Thu, 18 Jun 2020 01:34:23 +0000
Message-ID: <90430.c645715585@nixpkgs.nixlore.dev>
In-Reply-To: <90430@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#issuecomment-645715585
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding:
- [x] The `newt` derivation will have to be modified to compile the `snack.so` required by `byobu-config`. This `snack.so` is compiled against `Python.h`.
- [x] The `snack.so` along with `libnewt.so` will have to be available in `byobu`s environment.
    I don't know whether including `newt` is enough for the proper environment variables to be available to `byobu-config`.

Update 1:
- I added `PYTHONVERS=${python3.pname}/` to `newt`s `makeFlags`. The `snack.so` is now compiled and available in `lib/python3/site-packages`
  I now need to find a way to have the `site-packages` in Byobu's `PYTHONPATH`.
