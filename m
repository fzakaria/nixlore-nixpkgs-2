From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 08:46:59 +0000
Message-ID: <91446.rc445403954@nixpkgs.nixlore.dev>
In-Reply-To: <91446.rc445400095@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev> <91446.rc445400095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r445403954
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
> @@ -21,9 +21,5 @@ buildPythonPackage rec {
>      homepage = "https://github.com/esphome/aioesphomeapi";
>      license = licenses.mit;
>      maintainers = with maintainers; [ dotlambda ];
> -
> -    # Home Assistant should pin protobuf to the correct version. Can be tested using
> -    #     nix-build -E "with import ./. {}; home-assistant.override { extraPackages = ps: [ ps.aioesphomeapi ]; }"

Can you please try to remove the version pin and see whether the package works? 

I think we should try to remove all unnecessary override hacks, especially if they go so deep like this one.
