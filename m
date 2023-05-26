From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-dl: init at 2022.10.31.1
Date: Fri, 26 May 2023 19:53:49 +0000
Message-ID: <229121.rc1207268062@nixpkgs.nixlore.dev>
In-Reply-To: <229121.rc1181232161@nixpkgs.nixlore.dev>
References: <229121@nixpkgs.nixlore.dev> <229121.rc1181232161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229121#discussion_r1207268062
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tidal-dl/default.nix b/pkgs/tools/audio/tidal-dl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, requests
> +, colorama
> +, prettytable
> +, pycrypto
> +, pydub
> +}:
> +let
> +  aigpy = buildPythonPackage rec {

I thought about it, and I think it's better for aigpy to be passed as an argument, so that it is overridable. It looked kinda bad in-lining it there, so I simply made aigpy a separate package anyway.
