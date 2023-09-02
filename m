From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Sat, 02 Sep 2023 11:44:48 +0000
Message-ID: <250435.rc1313813659@nixpkgs.nixlore.dev>
In-Reply-To: <250435.rc1312951226@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.rc1312951226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1313813659
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -79,7 +80,12 @@ mkDerivation rec {
> [...]
> -    ./0001-Fix-string-formatting-in-tests.patch
> +    (fetchpatch {
> +      name = "openroad-fix-fmt-10.patch";
> +      url = "https://github.com/The-OpenROAD-Project/OpenROAD/commit/9396f07f28e0260cd64acfc51909f6566b70e682.patch";
> +      hash = "sha256-jy8K8pdhSswVz6V6otk8JAI7nndaFVMuKQ/4A3Kzwns=";
> +    })
> +    ./0001-Disable-failing-regression-tests.patch
>      ./0002-Ignore-warning-on-stderr.patch

> No, but I can't really work on openROAD right now because or-tools is broken...

Fair enough, I understand it's not your area of responsibility, but I'd suggest something simple as:

```suggestion
    # Upstream is not aware of these failures
    ./0001-Disable-failing-regression-tests.patch
    # This is an issue we experience in the sandbox, and upstream 
    # probably wouldn't mind merging this change, but no PR was opened.
    ./0002-Ignore-warning-on-stderr.patch
```
