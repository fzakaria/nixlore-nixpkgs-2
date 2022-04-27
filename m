From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsq: replace package test with upstream test script
Date: Wed, 27 Apr 2022 15:45:28 +0000
Message-ID: <170591.rc859959484@nixpkgs.nixlore.dev>
In-Reply-To: <170591.rc859928418@nixpkgs.nixlore.dev>
References: <170591@nixpkgs.nixlore.dev> <170591.rc859928418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170591#discussion_r859959484
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dsq/default.nix b/pkgs/tools/misc/dsq/default.nix
> @@ -22,35 +25,38 @@ buildGoModule rec {
> [...]
> +      taxiCsv = fetchurl {
> +        url = taxiCsvUrl;
> +        hash = "sha256-CXJPraOYAy5tViDcBi9gxI/rJ3ZXqOa/nJ/d+aREV+M=";
> +      };
> +    in
> +    ''
> +      substituteInPlace scripts/test.py \
> +        --replace '${taxiCsvUrl}' file://${taxiCsv} \

Oh, of course. Thanks!
