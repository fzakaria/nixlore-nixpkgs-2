From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sat, 25 Nov 2023 22:15:26 +0000
Message-ID: <228099.rc1405245959@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1364499366@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1364499366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1405245959
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontfeatures/default.nix b/pkgs/development/python-modules/fontfeatures/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    # Failing upstream:
> +    # https://github.com/simoncozens/fontFeatures/pull/60#issuecomment-1518963962
> +    # Have to write out the -k option instead of using disabledTests because
> +    # of the test parameter.
> +    "-k 'not (test_round_trip and mark_attachment)'"

No, that didn't work because it's a parametrized test... but the test is passing in the latest upstream release now.
