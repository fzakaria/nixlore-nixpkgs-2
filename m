From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: leverage systemd credentials
Date: Fri, 21 Jul 2023 13:36:05 +0000
Message-ID: <244356.rc1270685979@nixpkgs.nixlore.dev>
In-Reply-To: <244356.rc1269820100@nixpkgs.nixlore.dev>
References: <244356@nixpkgs.nixlore.dev> <244356.rc1269820100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244356#discussion_r1270685979
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -38,16 +38,20 @@ let
>          default = null;
>          description = lib.mdDoc ''
>            Specifies the (clear text) password for the MQTT User.
> +          The text is transmitted to the underling systemd
> +          service unit as a systemd credential.

in that case we'd prefer this be explicit in its effects, ie removed from the in-store options and have the file options say something like `No special permissions need to be set on this file.` or similar. implying that via the mechanism used requires knowledge of the mechanism (which still seems to be thin on the ground for systemd credentials)
