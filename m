From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faker: 4.18.0 -> 5.5.1
Date: Wed, 13 Jan 2021 19:56:50 +0000
Message-ID: <109269.rc556791729@nixpkgs.nixlore.dev>
In-Reply-To: <109269.rc556505947@nixpkgs.nixlore.dev>
References: <109269@nixpkgs.nixlore.dev> <109269.rc556505947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109269#discussion_r556791729
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
> @@ -1,59 +1,45 @@
> [...]
> -  ]
> -  ++ lib.optionals (pythonOlder "3.3") [ mock ]
> -  ++ lib.optionals (pythonOlder "3.0") [ more-itertools ];
> +  ];
>  
>    # avoid tests which import random2, an abandoned library
>    pytestFlagsArray = [
>      "--ignore=tests/providers/test_ssn.py"

Unfortunately, [yes](https://github.com/joke2k/faker/blob/master/tests/providers/test_ssn.py#L10).
