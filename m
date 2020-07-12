From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Sun, 12 Jul 2020 20:55:31 +0000
Message-ID: <93006.rc453362513@nixpkgs.nixlore.dev>
In-Reply-To: <93006.rc453354902@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev> <93006.rc453354902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006#discussion_r453362513
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/bluez-qt.nix b/pkgs/development/libraries/kde-frameworks/bluez-qt.nix
> @@ -14,6 +14,6 @@ mkDerivation {
>    propagatedBuildInputs = [ qtbase ];
>    preConfigure = ''
>      substituteInPlace CMakeLists.txt \
> -      --replace /lib/udev/rules.d "$bin/lib/udev/rules.d"
> +      --replace /lib/udev/rules.d "$out/lib/udev/rules.d"

Right: `getLib` [falls back to](https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L458) `.out`, and only then to default.
