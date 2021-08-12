From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] citra 2020-12-07 -> 2021-06-22
Date: Thu, 12 Aug 2021 09:27:40 +0000
Message-ID: <128541.rc687545097@nixpkgs.nixlore.dev>
In-Reply-To: <128541.rc666064873@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev> <128541.rc666064873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541#discussion_r687545097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,14 +1,16 @@
> [...]
> -    rev = "3f13e1cc2419fac837952c44d7be9db78b054a2f";
> -    sha256 = "1bbg8cwrgncmcavqpj3yp4dbfkip1i491krp6dcpgvsd5yfr7f0v";
> +  src = fetchFromGitHub {
> +    owner = "citra-emu";
> +    repo = "citra";
> +    rev = "afed4953bccfb9b39558cf196492c2558ca1f109";
> +    sha256 = "11sicbgxa54wwj3jrklprqiznpxjqmxrymz23lvccyybq3pnmfqj";
> +    fetchSubmodules = true;

Ideally we don't want to fetchSubmodules at all. If that is not possible than we should remove all projects which we have in nixpkgs via rm in postPatch and provide our versions of those libraries.
