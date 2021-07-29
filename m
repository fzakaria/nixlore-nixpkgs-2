From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia: fix farming with a pool
Date: Thu, 29 Jul 2021 17:27:03 +0000
Message-ID: <131824.rc679349104@nixpkgs.nixlore.dev>
In-Reply-To: <131824.rc679142016@nixpkgs.nixlore.dev>
References: <131824@nixpkgs.nixlore.dev> <131824.rc679142016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131824#discussion_r679349104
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

> I am fine with vendoring some typescript/js https://github.com/Chia-Network/chia-blockchain-gui but vendoring a ca is not fine for me https://github.com/Chia-Network/mozilla-ca. We should use the nix one.

I am confused as to what derivation the canonical Mozilla CA bundle lives in. please tell me.

[`nix-locate cacert.pem`](https://gist.github.com/lourkeur/bd389ba7922bb952b342cbaf55992c87)
