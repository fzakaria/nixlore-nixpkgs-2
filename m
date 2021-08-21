From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeroc-ice-36: 3.6.3 -> 3.6.5, fix; zeroc-ice: 3.7.2 -> 3.7.6, enable tests; both: clarify license
Date: Sat, 21 Aug 2021 18:01:34 +0000
Message-ID: <135087.rc693383590@nixpkgs.nixlore.dev>
In-Reply-To: <135087.patch.b6266dce644e@nixpkgs.nixlore.dev>
References: <135087@nixpkgs.nixlore.dev> <135087.patch.b6266dce644e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135087#discussion_r693383590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeroc-ice/default.nix b/pkgs/development/libraries/zeroc-ice/default.nix
> @@ -51,12 +53,23 @@ in stdenv.mkDerivation rec {
> [...]
> +  checkPhase = with lib; let
> +    # these tests require network access so we need to skip them.
> +    brokenTests = map escapeRegex [
> +      "Ice/udp" "Glacier2" "IceGrid/simple" "IceStorm" "IceDiscovery/simple"
> +    ];
> +  in ''
> +    runHook preCheck
> +    ${python3}/bin/python3 ./cpp/allTests.py --rfilter='${concatStringsSep "|" brokenTests}'

```suggestion
    ${python3.interpreter} ./cpp/allTests.py --rfilter='${concatStringsSep "|" brokenTests}'
```
