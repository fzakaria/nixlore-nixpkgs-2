From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: leverage systemd credentials
Date: Thu, 20 Jul 2023 18:26:04 +0000
Message-ID: <244356.rc1269820100@nixpkgs.nixlore.dev>
In-Reply-To: <244356.patch.533ff8546ba1@nixpkgs.nixlore.dev>
References: <244356@nixpkgs.nixlore.dev> <244356.patch.533ff8546ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244356#discussion_r1269820100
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

```suggestion
```
how credentials are moved around should be an implementation detail. can't think of a situation where specifying this would make a difference, do you have one in mind?
