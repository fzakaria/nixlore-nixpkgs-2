From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Mon, 25 Sep 2023 10:35:09 +0000
Message-ID: <254647.rc1335704320@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323596920@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323596920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1335704320
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
>            for more details.
>          '';
>        };
> +      ensure-profiles = {
> +        profiles = mkOption {
> +          type = types.attrsOf ini.type;

Let's say something like this:
```
let
    isValidWiFiProfile =  ...;
    isValidConnection = connection: profile: hasAttr "id" connection && hasAttr "type" connection && (connection.type == "wifi" -> isValidWiFiProfile profile);
    isValidProfile = profile: (hasAttr "connection" profile && isValidConnection profile.connection profile)
```

And hop, we realize that we are reinventing submodules type checking. So let's go for a submodule here with freeform type options.

Then, the asserts should only be on "if this is a WiFi connection, this should have those fields minimally", etc.
