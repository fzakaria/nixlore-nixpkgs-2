From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: fix build, switch to python 3, add a test
Date: Wed, 09 Sep 2020 17:43:18 +0000
Message-ID: <97435.rc485802890@nixpkgs.nixlore.dev>
In-Reply-To: <97435.patch.da58dd112a31@nixpkgs.nixlore.dev>
References: <97435@nixpkgs.nixlore.dev> <97435.patch.da58dd112a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97435#discussion_r485802890
X-GitHub-Login: jonringer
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

at this point, should we just bump to unstable?
