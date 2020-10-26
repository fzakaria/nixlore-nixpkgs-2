From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 17:07:33 +0000
Message-ID: <101771.rc512127339@nixpkgs.nixlore.dev>
In-Reply-To: <101771.patch.d3722a377fbb@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.patch.d3722a377fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512127339
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
> +    license = with lib.licenses; [ 
> +      asl20
> +      mit
> +    ];
> +    homepage = "https://github.com/ijl/orjson";
> +    broken = true; # Requires rust nightly

I don't see how that can work even if that hadn't required rust nightly -- have you tried on omething that builds with maturein and a common rust?
I mean it sounds like it'd require internet or vendoring cargo deps like we do in other rust packages; otherwise maturin would just let cargo try to pull its deps as it feels like?
