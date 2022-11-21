From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Mon, 21 Nov 2022 23:27:27 +0000
Message-ID: <201453.rc1028606451@nixpkgs.nixlore.dev>
In-Reply-To: <201453.patch.c1ca692b06df@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev> <201453.patch.c1ca692b06df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#discussion_r1028606451
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +        cd ./examples
> +        for binary in $(find . -executable -type f -printf '%P\n' | grep -vE '\.so'); do
> +          cp "$binary" "$examples/bin/wlroots-$binary"
> +        done
> +      '';
> +
> +      # Test via TinyWL (the "minimum viable product" Wayland compositor based on wlroots):
> +      passthru.tests.tinywl = nixosTests.tinywl;

Oh, forgot to mention: This isn't right or rather only tests the correct version for `wlroots = wlroots_0_15;`. Not critical though so we could correct it in a followup PR.
