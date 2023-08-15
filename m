From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcanlock: init at 3.3.0; inn: init at 2.7.1
Date: Tue, 15 Aug 2023 21:10:00 +0000
Message-ID: <248320.rc1295119070@nixpkgs.nixlore.dev>
In-Reply-To: <248320.patch.13051a758880@nixpkgs.nixlore.dev>
References: <248320@nixpkgs.nixlore.dev> <248320.patch.13051a758880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248320#discussion_r1295119070
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/news/inn/default.nix b/pkgs/servers/news/inn/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  else if withPerl then
> +    [ "--with-perl" ]
> +  else if withPython3 then
> +    [ "--with-python" ]
> +  else if withSASL then
> +    [ "--with-sasl" ]
> +  else
> +    [ ]);

Are they mutual exclusive? If not, use `lib.optional` instead.
