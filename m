From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Fri, 24 Mar 2023 08:51:22 +0000
Message-ID: <222710.c1482452083@nixpkgs.nixlore.dev>
In-Reply-To: <222710@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#issuecomment-1482452083
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't use deprecated aliases like `openimageio2`, or at least not in nixpkgs. Fixed in [477de8d](https://github.com/NixOS/nixpkgs/commit/477de8d913e6e9b10ba1bb8c405002cada95e832)

Ah, I wasn't aware of that convention. Added #222867 

Looking at the nix-review code it looks like it *should* disable aliases when building (and https://github.com/Mic92/nixpkgs-review/issues/278 suggests that works), but it built this PR fine for me. My build is a little different from that issue though, might be a version thing I guess (it's showing `nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/aengelen/.cache/nixpkgs-review/pr-222710-6/build.nix`, but /home/aengelen/.cache/nixpkgs-review/pr-222710-6/build.nix does refer to a config that has allowAliases disabled)
