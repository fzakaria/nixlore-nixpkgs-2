From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia: fix farming with a pool
Date: Tue, 03 Aug 2021 08:51:23 +0000
Message-ID: <131824.rc681565554@nixpkgs.nixlore.dev>
In-Reply-To: <131824.rc679142016@nixpkgs.nixlore.dev>
References: <131824@nixpkgs.nixlore.dev> <131824.rc679142016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131824#discussion_r681565554
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -12,7 +12,8 @@ python3Packages.buildPythonApplication rec {
>      owner = "Chia-Network";
>      repo = "chia-blockchain";
>      rev = version;
> -    sha256 = "sha256-yS0/Fy2dj8VIbwv2J9sehP0VN0f/YDxu1k9WkaeEz8M=";
> +    fetchSubmodules = true;

good question: yes we do, there are still one useful file in that module besides the CA bundle. (currently an empty `__init__.py`, but that could change) Besides, there's also the gui bits which may become useful later.
