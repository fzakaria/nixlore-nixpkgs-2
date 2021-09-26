From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsdd: 0.6.2 -> 0.6.4
Date: Sun, 26 Sep 2021 13:12:11 +0000
Message-ID: <139516.rc716202580@nixpkgs.nixlore.dev>
In-Reply-To: <139516.rc716199894@nixpkgs.nixlore.dev>
References: <139516@nixpkgs.nixlore.dev> <139516.rc716199894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139516#discussion_r716202580
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wsdd/default.nix b/pkgs/servers/wsdd/default.nix
> @@ -1,28 +1,26 @@
> [...]
> -      sha256 = "1n9bqvh20nhnvnc5pxvzf9kk8nky6rmbmfryg65lfmr1hmg676zg";
> -    })
> -  ];
> +  patchPhase = ''
> +    # Increase timeout to socket urlopen
> +    # See https://github.com/christgau/wsdd/issues/80#issuecomment-76848906
> +    substituteInPlace src/wsdd.py \
> +      --replace '2.0' '5.0'

Replaced to patch.
