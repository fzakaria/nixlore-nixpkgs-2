From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: fix build, switch to python 3, add a test
Date: Fri, 11 Sep 2020 06:42:16 +0000
Message-ID: <97435.rc486806113@nixpkgs.nixlore.dev>
In-Reply-To: <97435.rc485802890@nixpkgs.nixlore.dev>
References: <97435@nixpkgs.nixlore.dev> <97435.rc485802890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97435#discussion_r486806113
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -12,15 +16,56 @@ with python2.pkgs; buildPythonApplication rec {
> [...]
> +
> +    # https://github.com/posativ/isso/issues/659
> +    # https://github.com/posativ/isso/pull/660
> +    (fetchpatch {
> +      name = "flask-caching-fix";
> +      url = "https://github.com/posativ/isso/pull/660.patch";
> +      sha256 = "09jgd28ldf2zhmg83fjwrimfn97pvcd5fnssi4241gd7z8dafi58";
> +    })

Of course if you prefer we can bump to unstable
