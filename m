From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeroc-ice-36: 3.6.3 -> 3.6.5, fix; zeroc-ice: 3.7.2 -> 3.7.6, enable tests; both: clarify license
Date: Sat, 21 Aug 2021 16:23:46 +0000
Message-ID: <135087.rc693373730@nixpkgs.nixlore.dev>
In-Reply-To: <135087.patch.b6266dce644e@nixpkgs.nixlore.dev>
References: <135087@nixpkgs.nixlore.dev> <135087.patch.b6266dce644e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135087#discussion_r693373730
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeroc-ice/default.nix b/pkgs/development/libraries/zeroc-ice/default.nix
> @@ -52,12 +53,23 @@ in stdenv.mkDerivation rec {
> [...]
>    outputs = [ "out" "bin" "dev" ];
>  
> +  doCheck = true;
> +  checkInputs = with python3.pkgs; [ passlib ];
> +  checkPhase = with lib; let
> +    # these tests require network access so we need to skip them.
> +    brokenTests = map escapeRegex [
> +      "Ice/udp" "Glacier2" "IceGrid/simple" "IceStorm" "IceDiscovery/simple"

this excludes about 20 of 90 tests, so I think it's still worth it.
