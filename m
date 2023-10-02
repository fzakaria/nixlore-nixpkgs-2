From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seasonal: init at 0.3.1
Date: Mon, 02 Oct 2023 06:06:51 +0000
Message-ID: <256348.rc1342304734@nixpkgs.nixlore.dev>
In-Reply-To: <256348.patch.5e6b138f309e@nixpkgs.nixlore.dev>
References: <256348@nixpkgs.nixlore.dev> <256348.patch.5e6b138f309e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256348#discussion_r1342304734
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seasonal/default.nix b/pkgs/development/python-modules/seasonal/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    scipy
> +    pandas
> +    matplotlib
> +  ];

```suggestion
  ];
  
  passthru.optional-dependencies = {
    csv = [
      pandas
    ];
    plot = [
      matplotlib
    ];
  };
```
https://github.com/welch/seasonal/blob/2a2396014d46283d0c7aff34cde5dafb6c462c58/setup.py#L38-L44
