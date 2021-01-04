From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: explicit reference to the gawk package
Date: Mon, 04 Jan 2021 21:06:17 +0000
Message-ID: <106751.c754218716@nixpkgs.nixlore.dev>
In-Reply-To: <106751@nixpkgs.nixlore.dev>
References: <106751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106751#issuecomment-754218716
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was it figured out why awk was previously available, but isn't anymore? it seems that whatever broke this also broke it on 20.09. (now backporting the change)
>
> ```
> [release-20.09 c5c6009fb43] nixos/sd-image: explicit reference to the gawk package
>  Author: Matej Urbas <matej.urbas@gmail.com>
>  Date: Sat Dec 12 15:23:04 2020 +0000
>  1 file changed, 1 insertion(+), 1 deletion(-)
> ```
The previous change (made 12 days before I hit this bug) introduced `awk` into the script (there was no `awk` before that).

I hit this bug when I was building a minimal image. The "regular"[1] image didn't have this bug. This implies that the `awk` package must have been placed into the PATH by some module that is imported in the regular image but not in my minimal one.

I suppose this bug hasn't been spotted before because not many people build minimal images and we have no tests for it. Perhaps it would be a good test to add? If you could point me to an example test I could use for inspiration then I could try and add one.

[1] By "regular" image I mean `nixos/modules/installer/cd-dvd/sd-image-aarch64.nix`, which imports `../../profiles/base.nix` and `../../profiles/installation-device.nix` (both of which I removed from my "minimal" configuration).
