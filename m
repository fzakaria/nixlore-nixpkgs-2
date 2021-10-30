From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoc: 0.8.0 -> 0.9.0, patch for wlroots 0.14
Date: Sat, 30 Oct 2021 01:06:19 +0000
Message-ID: <143785.rc739589617@nixpkgs.nixlore.dev>
In-Reply-To: <143785.patch.8325ff54d5db@nixpkgs.nixlore.dev>
References: <143785@nixpkgs.nixlore.dev> <143785.patch.8325ff54d5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143785#discussion_r739589617
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -15,36 +15,53 @@
> [...]
> +  wlroots_0_14_patch = runCommand "wlroots_0_14.patch" {
> +    nativeBuildInputs = [ patchutils ];
> +  } ''
> +    # There might be a nicer way to include only the first 7 commits in this
> +    # range, but this works.
> +    csplit --elide-empty-files ${upstream_wlroots_0_15_patch} '/^-- $/' '{*}'
> +    rm xx07
> +    cat xx* > first_7.patch

It may make more sense to include those patches one by one instead of doing this. We can have a helper function like [this](https://github.com/NixOS/mobile-nixos/blob/b34d0923aaaabe39240bdcdbfe05b08457211e5d/devices/pine64-pinephone/u-boot/default.nix#L14-L18) to make it cleaner.

For the patch that updates the submodule pin, we can probably move the edited patch in-tree since it's tiny anyways.
