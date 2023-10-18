From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:41:03 +0000
Message-ID: <228099.rc1364512012@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.9ef74b5fc467@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.9ef74b5fc467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364512012
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    # These require network access:
> +    "test_check_vertical_metrics_regressions"
> +    "test_check_cjk_vertical_metrics_regressions"
> +    "test_check_fontbakery_version_live_apis"
> +  ];
> +
> +  postInstall = ''
> +    install -D -m0644 snippets/fontbakery.bash-completion \

Nit: It might be safer to use `installShellFiles`.
