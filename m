From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: improve tests
Date: Tue, 03 May 2022 10:47:30 +0000
Message-ID: <171382.rc863659539@nixpkgs.nixlore.dev>
In-Reply-To: <171382.patch.56ab4f61bc8f@nixpkgs.nixlore.dev>
References: <171382@nixpkgs.nixlore.dev> <171382.patch.56ab4f61bc8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171382#discussion_r863659539
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
> @@ -1,79 +1,18 @@
> [...]
> -      runHook preInstall
> -
> -      tar czRf $out *
> -
> -      runHook postInstall
> -    '';
> -  };
> +  lxd-image = import ../release.nix {

I kinda liked testing with binary images, since that makes it clear when the test fails it's in the runtime and not in the image, but dogfooding is nice as well :+1:
