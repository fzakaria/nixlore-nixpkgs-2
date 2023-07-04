From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 04 Jul 2023 22:05:37 +0000
Message-ID: <240183.rc1252383693@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.81b55891f7d8@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.81b55891f7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1252383693
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/demesdraw/default.nix b/pkgs/development/python-modules/demesdraw/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # remove coverage arguments to pytest
> +    sed -i '/--cov/d' setup.cfg
> +  '';
> +
> +  env.MPLBACKEND = lib.optionalString stdenv.isDarwin "Agg";

```suggestion
    # This variable is needed to suppress the "Trace/BPT trap: 5" error in Darwin's checkPhase.
  # Not sure of the details, but we can avoid it by changing the matplotlib backend during testing.
  env.MPLBACKEND = lib.optionalString stdenv.isDarwin "Agg";
```
