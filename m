From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Mon, 07 Aug 2023 08:51:31 +0000
Message-ID: <246447.rc1285573633@nixpkgs.nixlore.dev>
In-Reply-To: <246447.rc1285271418@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.rc1285271418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1285573633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -8,6 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    nodes.machine = { config, lib, pkgs, ... }: {
>      services.invidious = {
>        enable = true;
> +      settings.hmac_key = "required-key";

Ok, then the only thing we could do is warn the user if neither `services.invidious.settings.hmac_key` or `services.invidious.extraSettingsFile` is not set.
But it might not even be our responsibility to make sure that someone's invidious config is correct or not.
