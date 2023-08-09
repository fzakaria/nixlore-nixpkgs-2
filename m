From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 15:06:44 +0000
Message-ID: <246447.rc1288684415@nixpkgs.nixlore.dev>
In-Reply-To: <246447.rc1285271418@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.rc1285271418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1288684415
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -8,6 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    nodes.machine = { config, lib, pkgs, ... }: {
>      services.invidious = {
>        enable = true;
> +      settings.hmac_key = "required-key";

The HMAC is used for app-level auth and CSRF tokens per https://github.com/iv-org/invidious/blob/master/config/config.example.yml#L437. I believe if it changes then you get some client credentials invalidated and errors thrown for existing sessions, users having to log out/clear cookies then log back in, etc. So you do want it to persist if possible, which is why they changed it to a mandatory config.
