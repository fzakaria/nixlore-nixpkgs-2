From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 12:47:08 +0000
Message-ID: <260006.rc1359372732@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359230959@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359230959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359372732
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> +        value = {
> +          module = "muc";
> +          extraConfig = muc.extraConfig or "";
> +          # these values are to preserve compatibility with this module pre nixos 23.11
> +          settings = {
> +            modules_enabled = optionals (muc.vcard_muc or true) [ "vcard_muc" ];
> +            name = muc.name or "Prosody Chatrooms";
> +            restrict_room_creation = muc.restrictRoomCreation or false;

Bad copy paste, thanks!
