From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 08:39:27 +0000
Message-ID: <91446.rc445399538@nixpkgs.nixlore.dev>
In-Reply-To: <91446.rc445391686@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev> <91446.rc445391686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r445399538
X-GitHub-Login: prusnak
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

I think that version pin is unnecessary. It seems it is pinned as a dependency of tensorflow. Currently, tensorflow is using protobuf 3.8 in nixpkgs anyway, not 3.6.

Another thing to notice is that esphome package (with which aioesphomeapi is supposed to work with) is pinning protobuf 3.10 for some reason.

I think we should try to remove all unnecessary override hacks, especially if they go so deep like this one.

For me, the package builds even with protobuf 3.12, but I have not tested it. Maybe you can try it as a home-assistant maintainer?
