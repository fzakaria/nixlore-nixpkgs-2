From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Wed, 21 Sep 2022 21:16:32 +0000
Message-ID: <189718.rc976992868@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc976815880@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc976815880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r976992868
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -10,6 +10,7 @@
>  , polkit
>  , systemdMinimal
>  , IOKit
> +, polkitSupport ? false

True, but the fact is polkit support makes pcscd unusable if you don't have polkit running.
The polkit support was added fairly recently (2b93e96d0bdf5cd98c6d7bd60af6e4dded4ab3d1) and it only caused trouble as far as I can tell: in addition to this issue it also formed a dependency cycle with dbus...
