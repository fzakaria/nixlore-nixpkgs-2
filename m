From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Wed, 18 Oct 2023 15:09:01 +0000
Message-ID: <259196.rc1364057861@nixpkgs.nixlore.dev>
In-Reply-To: <259196.patch.e103c5cfcf63@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev> <259196.patch.e103c5cfcf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1364057861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-lock-handler.nix b/nixos/tests/systemd-lock-handler.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta.maintainers = with pkgs.lib.maintainers; [ liff ];
> +
> +  enableOCR = true;
> +
> +  nodes.machine = { config, pkgs, ... }:
> +    let
> +      touch = "${pkgs.lib.getBin pkgs.coreutils}/bin/touch";

```suggestion
  meta.maintainers = with lib.maintainers; [ liff ];

  enableOCR = true;

  nodes.machine = { config, pkgs, ... }:
    let
      touch = "${lib.getBin pkgs.coreutils}/bin/touch";
```
please use lib
