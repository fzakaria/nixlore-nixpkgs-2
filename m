From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Sun, 08 Jan 2023 21:56:18 +0000
Message-ID: <208747.rc1064208169@nixpkgs.nixlore.dev>
In-Reply-To: <208747.patch.f9ec1b38740f@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev> <208747.patch.f9ec1b38740f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#discussion_r1064208169
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -402,6 +402,139 @@ rec {
> [...]
> +      literal = ind: x: ind + x;
> +
> +      bool = ind: x: literal ind (if x then "true" else "false");
> +      num = ind: x: literal ind (toString x);
> +      str = ind: x: literal ind ''"${x}"'';
> +      key = ind: x: literal ind "${x}: ";
> +      path = ind: x: literal ind (toString x);
> +      lit = ind: x: literal ind "${x}";

These should be escaped and/or validated, but that would be better to do in a proper program as infinisil suggests.
