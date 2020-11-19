From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Thu, 19 Nov 2020 22:01:50 +0000
Message-ID: <97152.rc527231456@nixpkgs.nixlore.dev>
In-Reply-To: <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r527231456
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -5,6 +5,7 @@ with lib;
>  let
>    cfg = config.services.packetbeat;
>    format = pkgs.formats.yaml {};
> +  attrsToList = attrSet: map (name: {"type" = name;} // attrSet.${name}) (builtins.attrNames attrSet);

@Infinisil This is the commit I talked about on IRC, however, this seems to only work on the default values, I have no idea how to make it apply to the settings set by a user.
