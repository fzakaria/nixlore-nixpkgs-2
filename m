From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Thu, 25 Aug 2022 14:33:53 +0000
Message-ID: <161278.rc955047442@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc954234481@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc954234481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r955047442
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +        for ((n = 0; n < ''${#symlinkTargets[*]}; n++)); do
> +          target=''${symlinkTargets[$n]}
> +          symlink=''${symlinkNames[$n]}
> +          if test "$symlink" != "none"; then
> +              mkdir -p $(dirname "$out/$symlink")
> +              ln -sT "$target" "$out/$symlink"
> +          fi
> +        done

something like this 340257ba5ec3094eff062c0439f136483e97eff7 ?
