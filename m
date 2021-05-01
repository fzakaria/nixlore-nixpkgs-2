From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: harden systemd unit and fix deprecation warnings
Date: Sat, 01 May 2021 10:44:30 +0000
Message-ID: <120536.rc624491477@nixpkgs.nixlore.dev>
In-Reply-To: <120536.rc624490818@nixpkgs.nixlore.dev>
References: <120536@nixpkgs.nixlore.dev> <120536.rc624490818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120536#discussion_r624491477
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -233,15 +232,50 @@ in
> [...]
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"

Yet systemd-analyze complains without it. If I drop it from the list I get

```
✗ SystemCallFilter=~@privileged      System call allow list defined fo…      0.2
```
