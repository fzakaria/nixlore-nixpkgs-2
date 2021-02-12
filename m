From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Feb 2021 13:50:02 +0000
Message-ID: <112477.rc575237334@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc574695184@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc574695184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r575237334
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,70 @@
> [...]
> +      dontInstall = true;
> +
> +      passthru = {
> +        packageName = name;
> +        env = shell self;
> +      };
> +    });
> +in pkg lib.fix

From my understanding, this allows the use of `self`, which is used only in `passthru.env`. I can confirm that trying to build `mobilizon.env` with `pkg lib.fix` produces an evaluation error, while with `lib.fix pkg` it builds but fails anaway with `variable $src or $srcs should point to the source`. In my opinion, we should drop the `passthru` and `lib.fix pkg` for now and open another PR if the need arises.
