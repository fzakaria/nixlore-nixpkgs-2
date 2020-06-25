From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 08:25:53 +0000
Message-ID: <91446.rc445391686@nixpkgs.nixlore.dev>
In-Reply-To: <91446@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r445391686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -32,13 +32,6 @@ let
>      (mkOverride "pyowm" "2.10.0"
>        "1xvcv3sbcn9na8cwz21nnjlixysfk5lymnf65d1nqkbgacc1mm4g")
>  
> -    # required by aioesphomeapi
> -    (self: super: {
> -      protobuf = super.protobuf.override {
> -        protobuf = protobuf3_6;

Home Assistant still pins protobuf to 3.6.1: https://github.com/home-assistant/core/blob/0.111.4/requirements_all.txt#L1115
I don't know if it works with a newer version
