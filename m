From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 183 -> 185
Date: Thu, 30 Sep 2021 16:03:41 +0000
Message-ID: <140056.rc719553586@nixpkgs.nixlore.dev>
In-Reply-To: <140056.patch.589e03f10909@nixpkgs.nixlore.dev>
References: <140056@nixpkgs.nixlore.dev> <140056.patch.589e03f10909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140056#discussion_r719553586
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -9,17 +9,22 @@
> [...]
>  
>    patches = [
>      ./ignore_links.patch
> +
> +    # due to https://salsa.debian.org/reproducible-builds/diffoscope/-/commit/953a599c2b903298b038b34abf515cea69f4fc19
> +    # the version detection of LLVM is broken and the comparison result is compared against
> +    # the expected result from LLVM 10 (rather than 7 which is our default).
> +    ./fix-tests.patch

This isn't reported yet, but I'm still awaiting approval for my salsa.debian.org and since it seems so hard to report bugs there (need another account, awaiting approval), I'm kinda loosing my motivation :sweat_smile:
