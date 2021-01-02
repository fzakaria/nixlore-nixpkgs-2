From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Sat, 02 Jan 2021 18:29:34 +0000
Message-ID: <106599.rc550907813@nixpkgs.nixlore.dev>
In-Reply-To: <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r550907813
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchgit {
> +    url = "git://git.osmocom.org/gr-osmosdr";
> +    rev = "v${version}";
> +    sha256 = {
> +      "3.7" = "0bf9bnc1c3c4yqqqgmg3nhygj6rcfmyk6pybi27f7461d2cw1drv";
> +      "3.8" = "HT6xlN6cJAnvF+s1g2I1uENhBJJizdADlLXeSD0rEqs=";
> +    }.${gnuradio.versionAttr.major};
> +  };

Considering the complexity of `disabled` vs `enabledOnly`, I'm not even sure what would be the fate of these derivations when 3.9 will come..
