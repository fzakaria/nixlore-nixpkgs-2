From: "canndrew" <canndrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternity-engine: 3.43.02 -> 4.02.00
Date: Mon, 30 Aug 2021 04:30:36 +0000
Message-ID: <129832.rc698163213@nixpkgs.nixlore.dev>
In-Reply-To: <129832.rc669203620@nixpkgs.nixlore.dev>
References: <129832@nixpkgs.nixlore.dev> <129832.rc669203620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129832#discussion_r698163213
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
> @@ -1,20 +1,21 @@
> [...]
> +  version = "4.02.00";
>    src = fetchFromGitHub {
>      owner = "team-eternity";
>      repo = "eternity";
>      rev = version;
> -    sha256 = "00kpq4k23hjmzjaymw3sdda7mqk8fjq6dzf7fmdal9fm7lfmj41k";
> +    sha256 = "0dlz7axbiw003bgwk2hl43w8r2bwnxhi042i1xwdiwaja0cpnf5y";
> +    fetchSubmodules = true;

The version of ADLMIDI that eternity includes as a submodule doesn't correspond to any git tag in the ADLMIDI repo. It appears to be ahead of the latest git tag. So a separate ADLMIDI package would have to be based on that specific git hash that eternity wants. Also the eternity build instructions don't explain how to build against a pre-built ADLMIDI. So is it worth splitting up like this?
