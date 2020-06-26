From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Fri, 26 Jun 2020 05:49:08 +0000
Message-ID: <91460.rc445979928@nixpkgs.nixlore.dev>
In-Reply-To: <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev> <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#discussion_r445979928
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diskonaut/default.nix b/pkgs/tools/misc/diskonaut/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # some tests fail due to non-portable (in terms of filesystems) measurements of block sizes
> +  # see https://github.com/imsnif/diskonaut/issues/50 for more info
> +  checkPhase = ''
> +    cargo test -- \
> +    --skip=tests::cases::ui::small_files_with_x_as_zero \
> +    --skip=tests::cases::ui::small_files_with_y_as_zero
> +  '';

Just disable tests altogether until the next release. aarch64 also still fails tests.

```suggestion
  doCheck = false;
```
