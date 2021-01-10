From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sun, 10 Jan 2021 16:28:39 +0000
Message-ID: <108835.rc554590499@nixpkgs.nixlore.dev>
In-Reply-To: <108835.patch.26a970df503c@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.patch.26a970df503c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554590499
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    boost
> +    libxcb
> +  ];
> +
> +  # Meson is no longer able to pick up Boost automatically.
> +  # https://github.com/NixOS/nixpkgs/issues/86131
> +  BOOST_INCLUDEDIR = "${stdenv.lib.getDev boost}/include";
> +  BOOST_LIBRARYDIR = "${stdenv.lib.getLib boost}/lib";

I just noticed when I copied this from `pulseeffects` I didn't change `stdenv.lib` to `lib`. I'll submit another update to just use `lib`: #108938
