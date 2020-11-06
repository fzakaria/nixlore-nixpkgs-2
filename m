From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: unstable-2020-08-24 -> 11.0
Date: Fri, 06 Nov 2020 21:49:29 +0000
Message-ID: <102943.rc519022595@nixpkgs.nixlore.dev>
In-Reply-To: <102943.rc518816356@nixpkgs.nixlore.dev>
References: <102943@nixpkgs.nixlore.dev> <102943.rc518816356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102943#discussion_r519022595
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -1,33 +1,39 @@
> [...]
> +  version = "11.0";
>  
>    src = fetchFromGitHub {
>      owner = "steveicarus";
>      repo = pname;
> -    rev = "d8556e4c86e1465b68bdc8d5ba2056ba95a42dfd";
> -    sha256 = "sha256-sT9j/0Q2FD5MOGpH/quMGvAuM7t7QavRHKD9lX7Elfs=";
> +    rev = "v" + stdenv.lib.replaceStrings ["."] ["_"] version;

Addressed in 589d7bc98866e9ef4c9ed413a2d07ff5c484ab51
