From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Wed, 24 May 2023 20:09:50 +0000
Message-ID: <232467.rc1204709492@nixpkgs.nixlore.dev>
In-Reply-To: <232467.rc1201291204@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev> <232467.rc1201291204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#discussion_r1204709492
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
> +      sha256 = "sha256-kaz0DePeO8nvKVonYJhs5f2+ps/5Xo5psjg1hoxzaiU=";
> +    })
> +  ];
> +
> +  # Multiple packages are download in srcs folder
> +  # -> need to specify where the unpack phase will `cd` into
> +  # use the `srcs` folder as the Root of the unpack phase

Here I would like to keep a message about this, because otherwise the unpackphase will not work correctly. And  IMO from the nixpkgs manual its not that easy to understand why this is necessary
