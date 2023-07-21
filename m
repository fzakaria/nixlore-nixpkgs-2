From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: leverage systemd credentials
Date: Fri, 21 Jul 2023 06:53:53 +0000
Message-ID: <244356.rc1270291103@nixpkgs.nixlore.dev>
In-Reply-To: <244356.rc1269820100@nixpkgs.nixlore.dev>
References: <244356@nixpkgs.nixlore.dev> <244356.rc1269820100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244356#discussion_r1270291103
X-GitHub-Login: datafoo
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

For texts, it is purely an implementation detail. The added comment was just for consistency with the descriptions for files.
For files, it is not just an implementation detail as they do not need special permissions anymore.
