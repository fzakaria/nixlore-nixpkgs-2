From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt: include qttranslations properly
Date: Fri, 04 Aug 2023 05:47:33 +0000
Message-ID: <246022.rc1284004795@nixpkgs.nixlore.dev>
In-Reply-To: <246022.rc1284002733@nixpkgs.nixlore.dev>
References: <246022@nixpkgs.nixlore.dev> <246022.rc1284002733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246022#discussion_r1284004795
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
> @@ -5,4 +5,10 @@
> [...]
>    pname = "qttranslations";
>    qtInputs = [ qttools ];
> +  outputs = [ "out" ];
> +
> +  # FIXME: this should probably be lifted into qtModule
> +  postFixup = ''
> +    rm -rf $out/nix-support
> +  '';

`qtModule` auto-propagates all of the dependencies, which is how a lot of things ended up depending on qttranslations when they really wanted qttools. This just nukes the propagated deps so it's harder to make the same mistake in new packages. I do still want to move this into qtModule as an optional flag or something but this worked well enough for a PoC.
