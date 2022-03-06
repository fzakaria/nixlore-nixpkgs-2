From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 1.7.2 -> 1.7.6
Date: Sun, 06 Mar 2022 13:04:56 +0000
Message-ID: <161935.rc820231782@nixpkgs.nixlore.dev>
In-Reply-To: <161935.rc820109800@nixpkgs.nixlore.dev>
References: <161935@nixpkgs.nixlore.dev> <161935.rc820109800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161935#discussion_r820231782
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -257,6 +258,10 @@ let
>          contrib/generate-version-script.py \
>          meson_post_install.sh \
>          po/test-deps
> +
> +      substituteInPlace data/installed-tests/fwupdmgr-p2p.sh \
> +        --replace "/usr/libexec/fwupd/fwupd" $out/libexec/fwupd/fwupd \

Ah, that makes sense. I'm not familiar with Meson so have raised this as https://github.com/fwupd/fwupd/issues/4360. I've added a link to this issue in `postPatch` so we don't forget to improve this when it's fixed.
