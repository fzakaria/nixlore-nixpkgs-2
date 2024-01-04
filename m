From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Thu, 04 Jan 2024 12:37:36 +0000
Message-ID: <250953.rc1441700823@nixpkgs.nixlore.dev>
In-Reply-To: <250953.patch.68a106ac1949@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev> <250953.patch.68a106ac1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#discussion_r1441700823
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -26,10 +44,27 @@ in buildPythonApplication rec {
> [...]
> +  ];
> +
> +  patches = [
> +    # fix for running tests with a temporary home - remove next release
> +    # https://gramps-project.org/bugs/view.php?id=12577
> +    (fetchpatch {
> +      url = "https://github.com/gramps-project/gramps/commit/1e95d8a6b5193d655d8caec1e6ab13628ad123db.patch";
> +      sha256 = "sha256-2riWB13Yl+tk9+Tuo0YDLoxY2Rc0xrJKfb+ZU7Puzxk=";

```suggestion
      hash = "sha256-2riWB13Yl+tk9+Tuo0YDLoxY2Rc0xrJKfb+ZU7Puzxk=";
```
