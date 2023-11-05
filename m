From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-socks: 0.8.1 -> 0.8.4
Date: Sun, 05 Nov 2023 19:03:26 +0000
Message-ID: <259006.rc1382628712@nixpkgs.nixlore.dev>
In-Reply-To: <259006.patch.0f857f9932a4@nixpkgs.nixlore.dev>
References: <259006@nixpkgs.nixlore.dev> <259006.patch.0f857f9932a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259006#discussion_r1382628712
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-socks/default.nix b/pkgs/development/python-modules/aiohttp-socks/default.nix
> @@ -1,26 +1,48 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit version;
> -    pname = "aiohttp_socks";
> -    hash = "sha256-duWEJDS5Ts3EWNRZ8MJcD7buMh3FRKA+bJiO3P7QWz0=";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {

Why is this change from `fetchPypi` to `fetchFromGithub` necessary?
